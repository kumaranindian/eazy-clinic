// Translation completeness report for the ARB resources.
//
//   dart run tool/l10n_report.dart            # print the report
//   dart run tool/l10n_report.dart --out F.md # write it to a file
//   dart run tool/l10n_report.dart --check    # exit 1 on any defect
//
// A defect is a missing key, a key English lacks, an empty value, or a
// placeholder / plural-argument that differs from the English template. Missing keys are never shown to
// users as raw keys: the generated localizations fall back to English.
import 'dart:convert';
import 'dart:io';

class LocaleReport {
  LocaleReport(this.locale, this.total);

  final String locale;
  final int total;
  final List<String> missing = [];
  final List<String> extra = [];
  final List<String> empty = [];
  final List<String> placeholderMismatches = [];
  final bool starter = false;

  int get translated => total - missing.length;
  double get percent => total == 0 ? 100 : translated * 100 / total;
  bool get hasDefects =>
      missing.isNotEmpty ||
      extra.isNotEmpty ||
      empty.isNotEmpty ||
      placeholderMismatches.isNotEmpty;
}

/// Argument names used by an ICU message: plain placeholders (`{name}`, also
/// glued to text as in `v{version}`) and the argument of plural/select
/// blocks. Branch bodies (`=0{none}`, `other{..}`, `verified{verified}`) are
/// text, not arguments, but placeholders inside them count.
Set<String> argumentsIn(String message) {
  final out = <String>{};
  var i = 0;

  void skipSpace() {
    while (i < message.length && message[i].trim().isEmpty) {
      i++;
    }
  }

  String word() {
    final start = i;
    while (i < message.length && RegExp(r'[\w=]').hasMatch(message[i])) {
      i++;
    }
    return message.substring(start, i);
  }

  // Skips to the `}` closing the current block (nesting aware).
  void skipBlock() {
    var depth = 1;
    while (i < message.length && depth > 0) {
      if (message[i] == '{') depth++;
      if (message[i] == '}') depth--;
      i++;
    }
  }

  late void Function({required bool nested}) text;

  void argument() {
    skipSpace();
    final name = word();
    skipSpace();
    if (name.isNotEmpty) out.add(name);
    if (i < message.length && message[i] == '}') {
      i++;
      return;
    }
    if (i < message.length && message[i] == ',') {
      i++;
      skipSpace();
      final type = word();
      skipSpace();
      if (type == 'plural' || type == 'select' || type == 'selectordinal') {
        if (i < message.length && message[i] == ',') i++;
        while (i < message.length) {
          skipSpace();
          if (i >= message.length) break;
          if (message[i] == '}') {
            i++;
            return;
          }
          word(); // selector: =0, one, other, verified ...
          skipSpace();
          if (i < message.length && message[i] == '{') {
            i++;
            text(nested: true);
          } else {
            i++; // malformed: move on
          }
        }
        return;
      }
    }
    skipBlock(); // {amount, number, ...} and anything else
  }

  text = ({required bool nested}) {
    while (i < message.length) {
      final c = message[i];
      if (c == '{') {
        i++;
        argument();
      } else if (c == '}' && nested) {
        i++;
        return;
      } else {
        i++;
      }
    }
  };

  text(nested: false);
  return out;
}

Map<String, String> _load(File f) {
  final json = jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;
  return {
    for (final e in json.entries)
      if (!e.key.startsWith('@') && e.value is String) e.key: e.value as String,
  };
}

List<LocaleReport> analyze(String arbDir) {
  final dir = Directory(arbDir);
  final files =
      dir
          .listSync()
          .whereType<File>()
          .where((f) => RegExp(r'app_[a-z]+\.arb$').hasMatch(f.path))
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));
  final en = _load(files.firstWhere((f) => f.path.endsWith('app_en.arb')));
  final reports = <LocaleReport>[];
  for (final f in files) {
    final locale = RegExp(r'app_([a-z]+)\.arb$').firstMatch(f.path)!.group(1)!;
    final r = LocaleReport(locale, en.length);
    final tr = _load(f);
    for (final e in en.entries) {
      final v = tr[e.key];
      if (v == null) {
        r.missing.add(e.key);
      } else if (v.trim().isEmpty) {
        r.empty.add(e.key);
      } else if (locale != 'en' &&
          argumentsIn(v).difference(argumentsIn(e.value)).isNotEmpty) {
        r.placeholderMismatches.add(e.key);
      } else if (locale != 'en' &&
          argumentsIn(e.value).difference(argumentsIn(v)).isNotEmpty) {
        r.placeholderMismatches.add(e.key);
      }
    }
    if (locale != 'en') {
      r.extra.addAll(tr.keys.where((k) => !en.containsKey(k)));
    }
    reports.add(r);
  }
  return reports;
}

String toMarkdown(List<LocaleReport> reports) {
  final b = StringBuffer()
    ..writeln(
      '| Locale | Keys | Translated | Missing | Extra | Empty | Placeholder mismatches | Complete |',
    )
    ..writeln('|---|---|---|---|---|---|---|---|');
  for (final r in reports) {
    b.writeln(
      '| ${r.locale} | ${r.total} | ${r.translated} | ${r.missing.length} | '
      '${r.extra.length} | '
      '${r.empty.length} | ${r.placeholderMismatches.length} | '
      '${r.percent.toStringAsFixed(1)}% |',
    );
  }
  for (final r in reports.where((r) => r.hasDefects)) {
    b
      ..writeln()
      ..writeln('**${r.locale}**');
    if (r.missing.isNotEmpty) b.writeln('- missing: ${r.missing.join(', ')}');
    if (r.extra.isNotEmpty) {
      b.writeln('- not in English: ${r.extra.join(', ')}');
    }
    if (r.empty.isNotEmpty) b.writeln('- empty: ${r.empty.join(', ')}');
    if (r.placeholderMismatches.isNotEmpty) {
      b.writeln(
        '- placeholder mismatch: ${r.placeholderMismatches.join(', ')}',
      );
    }
  }
  return b.toString();
}

void main(List<String> args) {
  final reports = analyze('lib/l10n');
  final md = toMarkdown(reports);
  final out = args.contains('--out') ? args[args.indexOf('--out') + 1] : null;
  if (out != null) {
    File(out).writeAsStringSync(md);
  } else {
    stdout.write(md);
  }
  if (args.contains('--check') && reports.any((r) => r.hasDefects)) exit(1);
}
