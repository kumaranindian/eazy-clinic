/// CSV reading and writing for bulk imports and exports (RFC 4180).
///
/// Shared by the backend (templates, error reports) and the apps (reading the
/// file the user picked), so both sides agree on what a cell is.
library;

/// A CSV file that cannot be read at all (as opposed to a row with bad data).
class CsvFormatException implements Exception {
  const CsvFormatException(this.message, {this.line});

  final String message;

  /// 1-based line in the file where the problem was found, if known.
  final int? line;

  @override
  String toString() =>
      'CsvFormatException(${line == null ? '' : 'line $line: '}$message)';
}

/// One data record of a CSV file.
class CsvRecord {
  const CsvRecord(this.line, this.cells);

  /// 1-based line in the file where the record starts (the header is line 1),
  /// so error messages point at the line a spreadsheet program shows.
  final int line;
  final List<String> cells;

  bool get isBlank => cells.every((c) => c.trim().isEmpty);
}

/// A parsed CSV file: the header row and the data records after it.
class CsvTable {
  const CsvTable(this.header, this.records);

  final List<String> header;
  final List<CsvRecord> records;
}

/// Parses [text] as CSV with a header row.
///
/// * Accepts `,` or `;` as the separator (spreadsheets in many locales write
///   `;`): the one that appears in the header outside quotes wins.
/// * Accepts LF, CRLF and CR line endings and a UTF-8 byte-order mark.
/// * Quoted cells may contain separators, quotes (`""`) and line breaks.
/// * Header names are trimmed; blank records are dropped.
///
/// Throws [CsvFormatException] for an unterminated quote, an empty file or
/// more than [maxRecords] data records.
CsvTable parseCsv(String text, {int maxRecords = 100000}) {
  var s = text;
  if (s.startsWith('﻿')) s = s.substring(1);
  if (s.trim().isEmpty) {
    throw const CsvFormatException('The file is empty.');
  }
  final sep = _detectSeparator(s);
  final rows = <CsvRecord>[];
  var cells = <String>[];
  final cell = StringBuffer();
  var inQuotes = false;
  var quotedCell = false;
  var line = 1;
  var recordLine = 1;
  var quoteStartLine = 1;

  void endCell() {
    cells.add(quotedCell ? cell.toString() : cell.toString().trim());
    cell.clear();
    quotedCell = false;
  }

  void endRecord() {
    endCell();
    rows.add(CsvRecord(recordLine, cells));
    cells = <String>[];
  }

  for (var i = 0; i < s.length; i++) {
    final c = s[i];
    if (inQuotes) {
      if (c == '"') {
        if (i + 1 < s.length && s[i + 1] == '"') {
          cell.write('"');
          i++;
        } else {
          inQuotes = false;
        }
      } else {
        if (c == '\n' ||
            (c == '\r' && !(i + 1 < s.length && s[i + 1] == '\n'))) {
          line++;
        }
        cell.write(c);
      }
      continue;
    }
    if (c == '"' && cell.toString().trim().isEmpty) {
      // a quote at the start of a cell (after optional spaces) opens it
      cell.clear();
      inQuotes = true;
      quotedCell = true;
      quoteStartLine = line;
    } else if (c == sep) {
      endCell();
    } else if (c == '\r' || c == '\n') {
      if (c == '\r' && i + 1 < s.length && s[i + 1] == '\n') i++;
      endRecord();
      line++;
      recordLine = line;
    } else {
      // includes text after a closing quote ("ab"c), kept as spreadsheets do
      cell.write(c);
    }
  }
  if (inQuotes) {
    throw CsvFormatException(
      'A quoted value is not closed.',
      line: quoteStartLine,
    );
  }
  if (cell.isNotEmpty || cells.isNotEmpty || quotedCell) endRecord();

  final header = rows.first.cells.map((e) => e.trim()).toList();
  final records = [
    for (final r in rows.skip(1))
      if (!r.isBlank) r,
  ];
  if (records.length > maxRecords) {
    throw CsvFormatException(
      'The file has ${records.length} rows; the limit is $maxRecords.',
    );
  }
  return CsvTable(header, records);
}

String _detectSeparator(String s) {
  var commas = 0;
  var semicolons = 0;
  var inQuotes = false;
  for (var i = 0; i < s.length; i++) {
    final c = s[i];
    if (c == '"') inQuotes = !inQuotes;
    if (inQuotes) continue;
    if (c == '\n' || c == '\r') break;
    if (c == ',') commas++;
    if (c == ';') semicolons++;
  }
  return semicolons > commas ? ';' : ',';
}

/// One CSV cell. Text that a spreadsheet would run as a formula (starting
/// with `=`, `+`, `-`, `@`, a tab or a carriage return) is prefixed with an
/// apostrophe so it is shown, not executed.
String csvCell(Object? v) {
  if (v == null) return '';
  var s = '$v';
  if (v is String && s.isNotEmpty && '=+-@\t\r'.contains(s[0])) s = "'$s";
  if (s.contains(',') ||
      s.contains(';') ||
      s.contains('"') ||
      s.contains('\n') ||
      s.contains('\r')) {
    s = '"${s.replaceAll('"', '""')}"';
  }
  return s;
}

/// A CSV document: [header] then [rows], CRLF line endings (what spreadsheet
/// programs expect) and a UTF-8 byte-order mark so Excel reads non-ASCII
/// names correctly.
String writeCsv(List<String> header, Iterable<List<Object?>> rows) {
  final b = StringBuffer('﻿')
    ..write(header.map(csvCell).join(','))
    ..write('\r\n');
  for (final r in rows) {
    b
      ..write(r.map(csvCell).join(','))
      ..write('\r\n');
  }
  return b.toString();
}
