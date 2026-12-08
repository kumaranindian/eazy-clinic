import 'dart:convert';
import 'dart:typed_data';

import 'package:app_core/app_core.dart' show AppLocalizations;
import 'package:common_models/common_models.dart';
import 'package:utilities/utilities.dart';

import '../control_plane/data/control_plane_repository.dart' show Json;

/// Largest file accepted (a 1000-row patient file is well below this).
const int maxImportFileBytes = 2 * 1024 * 1024;

/// What the clinic screens can import, with where each lives.
enum ImportTarget {
  patients(
    'patients',
    'Patients',
    'patient',
    'patients',
    '/clinic/patients',
    ClinicPermission.patientsCreate,
  ),
  doctors(
    'doctors',
    'Doctors',
    'doctor',
    'doctors',
    '/clinic/doctors',
    ClinicPermission.doctorsCreate,
  ),
  staff(
    'staff',
    'Staff',
    'staff member',
    'staff members',
    '/clinic/staff',
    ClinicPermission.staffCreate,
  ),
  services(
    'services',
    'Services and charges',
    'service',
    'services',
    '/clinic/billing/services',
    ClinicPermission.serviceCatalogueManage,
  ),
  appointmentTypes(
    'appointment-types',
    'Appointment types',
    'appointment type',
    'appointment types',
    '/clinic/appointment-types',
    ClinicPermission.appointmentTypesManage,
  );

  const ImportTarget(
    this.kind,
    this.title,
    this.noun,
    this.plural,
    this.listRoute,
    this.permission,
  );

  /// The backend's import kind (`/imports/{kind}/...`).
  final String kind;
  final String title;
  final String noun;
  final String plural;
  final String listRoute;
  final String permission;

  String count(int n) => '$n ${n == 1 ? noun : plural}';

  /// [plural] in the user's language ("patients").
  String pluralIn(AppLocalizations t) => switch (this) {
    patients => t.importPluralPatients,
    doctors => t.importPluralDoctors,
    staff => t.importPluralStaff,
    services => t.importPluralServices,
    appointmentTypes => t.importPluralAppointmentTypes,
  };

  /// [noun] in the user's language ("patient").
  String nounIn(AppLocalizations t) => switch (this) {
    patients => t.importNounPatient,
    doctors => t.importNounDoctor,
    staff => t.importNounStaff,
    services => t.importNounService,
    appointmentTypes => t.importNounAppointmentType,
  };

  /// The list screen's name inside "Back to …".
  String listNameIn(AppLocalizations t) => switch (this) {
    staff => t.importListStaff,
    services => t.importListServices,
    _ => pluralIn(t),
  };

  /// [count] in the user's language ("1 patient", "3 patients").
  String countIn(AppLocalizations t, int n) => switch (this) {
    patients => t.importCountPatients(n),
    doctors => t.importCountDoctors(n),
    staff => t.importCountStaff(n),
    services => t.importCountServices(n),
    appointmentTypes => t.importCountAppointmentTypes(n),
  };

  static ImportTarget? fromKind(String? kind) {
    for (final t in values) {
      if (t.kind == kind) return t;
    }
    return null;
  }
}

/// A file the user picked, read and split into rows (nothing sent yet).
class ImportFile {
  ImportFile._(this.name, this.header, this.rows);

  final String name;
  final List<String> header;

  /// Data rows to import (comment rows starting with `#` removed).
  final List<CsvRecord> rows;

  /// Reads [bytes] as CSV. Throws [ImportFileException] with a message for
  /// the user when the file cannot be used.
  static ImportFile read(String name, Uint8List bytes, {required int maxRows}) {
    if (!name.toLowerCase().endsWith('.csv')) {
      throw ImportFileException(
        'Choose a .csv file. In Excel use File → Save As → "CSV UTF-8".',
        localized: (t) => t.importErrNotCsv,
      );
    }
    if (bytes.length > maxImportFileBytes) {
      throw ImportFileException(
        'The file is larger than 2 MB. Split it into smaller files.',
        localized: (t) => t.importErrTooLarge,
      );
    }
    String text;
    try {
      text = utf8.decode(bytes);
    } on FormatException {
      // Older "CSV (Comma delimited)" saves from Excel are not UTF-8.
      text = latin1.decode(bytes);
    }
    final CsvTable table;
    try {
      table = parseCsv(text);
    } on CsvFormatException catch (e) {
      final line = e.line;
      throw ImportFileException(
        'The file could not be read${line == null ? '' : ' (line $line)'}: '
        '${e.message}',
        localized: (t) => line == null
            ? t.importErrUnreadable(e.message)
            : t.importErrUnreadableLine(line, e.message),
      );
    }
    final rows = [
      for (final r in table.records)
        if (!r.cells.first.trim().startsWith('#')) r,
    ];
    if (rows.isEmpty) {
      throw ImportFileException(
        'The file has no rows to import. Rows starting with # are ignored.',
        localized: (t) => t.importErrNoRows,
      );
    }
    if (rows.length > maxRows) {
      throw ImportFileException(
        'The file has ${rows.length} rows; up to $maxRows can be imported at '
        'once. Split it into smaller files.',
        localized: (t) => t.importErrTooManyRows(rows.length, maxRows),
      );
    }
    return ImportFile._(name, table.header, rows);
  }
}

class ImportFileException implements Exception {
  const ImportFileException(this.message, {this.localized});

  /// English text (logs, tests).
  final String message;

  /// The same text in the user's language.
  final String Function(AppLocalizations t)? localized;

  String messageIn(AppLocalizations t) => localized?.call(t) ?? message;
}

/// The outcome of one row, from a check or an import.
class RowResult {
  const RowResult(this.line, this.status, this.errors, {this.id});

  factory RowResult.fromJson(Json j) =>
      RowResult(j['line']! as int, '${j['status']}', [
        for (final e in (j['errors'] as List?) ?? const [])
          RowError('${(e as Map)['column'] ?? ''}', '${e['message']}'),
      ], id: j['id'] as String?);

  final int line;

  /// `valid` / `invalid` (check) or `created` / `failed` (import).
  final String status;
  final List<RowError> errors;
  final String? id;

  bool get ok => status == 'valid' || status == 'created';

  RowResult withError(RowError e) => RowResult(
    line,
    ok && status == 'valid' ? 'invalid' : status,
    [...errors, e],
    id: id,
  );

  String get message => errors
      .map((e) => e.column.isEmpty ? e.message : '${e.column}: ${e.message}')
      .join(' ');
}

class RowError {
  const RowError(this.column, this.message);
  final String column;
  final String message;
}

String _norm(String s) => s.toLowerCase().replaceAll(RegExp(r'[\s_\-]+'), '');

/// Rows that repeat an earlier row's unique key (as the spec defines them),
/// across the whole file: line → error. The server checks each chunk; this
/// catches repeats that fall into different chunks. Pass [t] for messages
/// in the user's language (column names stay as in the file).
Map<int, RowError> duplicatesInFile(
  ImportFile file,
  Json spec, [
  AppLocalizations? t,
]) {
  final index = <String, int>{};
  for (var i = 0; i < file.header.length; i++) {
    index[_norm(file.header[i])] = i;
  }
  final out = <int, RowError>{};
  for (final key in (spec['uniqueKeys'] as List? ?? const [])) {
    final cols = (key as List).cast<String>();
    final positions = [for (final c in cols) index[_norm(c)]];
    if (positions.any((p) => p == null)) continue;
    final first = <String, int>{};
    for (final r in file.rows) {
      final parts = [
        for (final p in positions) p! < r.cells.length ? _norm(r.cells[p]) : '',
      ];
      if (parts.any((p) => p.isEmpty)) continue;
      final k = parts.join('|');
      final earlier = first[k];
      if (earlier == null) {
        first[k] = r.line;
      } else {
        out.putIfAbsent(
          r.line,
          () => RowError(
            cols.first,
            t == null
                ? 'Same ${cols.join(' and ')} as line $earlier.'
                : t.importDuplicate(
                    cols.reduce((a, b) => t.commonAndJoin(a, b)),
                    earlier,
                  ),
          ),
        );
      }
    }
  }
  return out;
}

/// The request body for [rows].
Json chunkBody(ImportFile file, List<CsvRecord> rows) => {
  'header': file.header,
  'rows': [
    for (final r in rows) {'line': r.line, 'cells': r.cells},
  ],
};

List<List<T>> chunksOf<T>(List<T> items, int size) => [
  for (var i = 0; i < items.length; i += size)
    items.sublist(i, i + size > items.length ? items.length : i + size),
];

/// A CSV of the rows that were not imported, with their problems in an
/// `importErrors` column. The file can be fixed and imported again as it
/// is: the importer ignores that column.
String errorReport(ImportFile file, Iterable<RowResult> results) {
  final byLine = {for (final r in file.rows) r.line: r.cells};
  final header = [
    ...file.header.where((h) => _norm(h) != _norm('importErrors')),
    'importErrors',
  ];
  final skip = {
    for (var i = 0; i < file.header.length; i++)
      if (_norm(file.header[i]) == _norm('importErrors')) i,
  };
  return writeCsv(header, [
    for (final r in results)
      if (!r.ok)
        [
          for (var i = 0; i < file.header.length; i++)
            if (!skip.contains(i))
              i < (byLine[r.line]?.length ?? 0) ? byLine[r.line]![i] : '',
          'Line ${r.line}: ${r.message}',
        ],
  ]);
}
