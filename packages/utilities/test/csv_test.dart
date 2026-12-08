import 'package:test/test.dart';
import 'package:utilities/utilities.dart';

void main() {
  group('parseCsv', () {
    test('reads a header and records with line numbers', () {
      final t = parseCsv('name,age\nAsha,34\nRavi,41\n');
      expect(t.header, ['name', 'age']);
      expect(t.records.map((r) => r.cells), [
        ['Asha', '34'],
        ['Ravi', '41'],
      ]);
      expect(t.records.map((r) => r.line), [2, 3]);
    });

    test('handles quotes, escaped quotes, separators and line breaks', () {
      final t = parseCsv(
        'name,note\r\n"Rao, Asha","said ""hi""\nthen left"\r\nRavi,ok',
      );
      expect(t.records[0].cells, ['Rao, Asha', 'said "hi"\nthen left']);
      // the quoted line break does not shift the next record's line number
      expect(t.records[1].line, 4);
      expect(t.records[1].cells, ['Ravi', 'ok']);
    });

    test('strips a BOM, trims unquoted cells and keeps quoted spaces', () {
      final t = parseCsv('﻿ name , age \n  Asha  ," 34 "');
      expect(t.header, ['name', 'age']);
      expect(t.records.single.cells, ['Asha', ' 34 ']);
    });

    test('detects semicolon-separated files', () {
      final t = parseCsv('name;fee\nAsha;"1,50"\n');
      expect(t.records.single.cells, ['Asha', '1,50']);
    });

    test('drops blank records and keeps short ones as they are', () {
      final t = parseCsv('a,b,c\n\n , ,\nx\n');
      expect(t.records.single.cells, ['x']);
      expect(t.records.single.line, 4);
    });

    test('CR-only line endings', () {
      final t = parseCsv('a\rb\rc');
      expect(t.records.map((r) => r.cells.single), ['b', 'c']);
    });

    test('rejects empty files, open quotes and too many rows', () {
      expect(() => parseCsv('  \n'), throwsA(isA<CsvFormatException>()));
      expect(
        () => parseCsv('a\n"open'),
        throwsA(isA<CsvFormatException>().having((e) => e.line, 'line', 2)),
      );
      expect(
        () => parseCsv('a\n1\n2\n3', maxRecords: 2),
        throwsA(isA<CsvFormatException>()),
      );
    });
  });

  group('writeCsv', () {
    test('quotes what needs quoting and neutralises formulas', () {
      final out = writeCsv(
        ['name', 'note'],
        [
          ['Rao, Asha', 'say "hi"'],
          ['=SUM(A1)', '+91 98765'],
          [null, 12],
        ],
      );
      expect(out, startsWith('﻿'));
      expect(
        out.substring(1),
        'name,note\r\n'
        '"Rao, Asha","say ""hi"""\r\n'
        "'=SUM(A1),'+91 98765\r\n"
        ',12\r\n',
      );
    });

    test('round-trips through parseCsv', () {
      final rows = [
        ['a;b', 'line\nbreak', 'plain'],
        ['', '"q"', 'x'],
      ];
      final t = parseCsv(writeCsv(['c1', 'c2', 'c3'], rows));
      expect(t.header, ['c1', 'c2', 'c3']);
      expect(t.records.map((r) => r.cells), [
        ['a;b', 'line\nbreak', 'plain'],
        ['', '"q"', 'x'],
      ]);
    });
  });
}
