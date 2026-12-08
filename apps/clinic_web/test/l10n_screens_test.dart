import 'package:app_core/app_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_shell_test.dart' show routerOf;
import 'control_plane_test.dart' show open;
import 'support/l10n_fixture.dart';

/// Opens every side-panel page (plus booking, registration and the four
/// appointment views) in Tamil, Hindi and Arabic and fails when an English
/// word that is not user data, a code or the brand is left on screen, or when
/// a page overflows.
void main() {
  setUpAll(() async {
    await RegionalDisplay.ensureInitialized();
  });
  setUp(RegionalDisplay.reset);

  final english = RegExp('[A-Za-z]{2,}');
  // IDs, codes, time zones and format tokens (ten_1, INV-000001,
  // Asia/Kolkata, YYYY-MM-DD) stay Latin on purpose.
  final code = RegExp(r'[0-9_/-]');

  // Digit policy: Arabic screens use Western digits only.
  final easternDigits = RegExp('[٠-٩۰-۹]');

  List<String> leftovers(WidgetTester t, L10nFixture f) {
    final allowed = {for (final w in f.dataWords) w.toLowerCase()};
    final found = <String>{};
    for (final text in visibleTexts(t.binding.rootElement!)) {
      if (easternDigits.hasMatch(text)) found.add('digits: $text');
      final s = text.replaceAll(excelMenuPath, '');
      for (final token in s.split(RegExp(r'[\s()\[\],.:;·،]+'))) {
        if (code.hasMatch(token)) continue;
        for (final m in english.allMatches(token)) {
          if (!allowed.contains(m.group(0)!.toLowerCase())) found.add(text);
        }
      }
    }
    return found.toList()..sort();
  }

  Future<void> go(WidgetTester t, String path) async {
    routerOf(t).go(path);
    await t.pumpAndSettle();
  }

  for (final language in ['ta', 'hi', 'ar']) {
    testWidgets('$language: every clinic page is translated', (t) async {
      final f = L10nFixture();
      await open(t, f.app(), '/clinic');
      ProviderScope.containerOf(
        t.element(find.byType(MaterialApp)),
      ).read(localePreferenceProvider.notifier).choose(language);
      await t.pumpAndSettle();

      final problems = <String, List<String>>{};
      Future<void> check(String name) async {
        final left = leftovers(t, f);
        if (left.isNotEmpty) problems[name] = left;
        final error = t.takeException();
        if (error != null) problems[name] = [...?problems[name], '$error'];
      }

      for (final path in [
        ...clinicNavRoutes,
        '/clinic/patients/new',
        '/clinic/appointments/new',
        '/clinic/appointments/walk-in',
        '/clinic/appointments/apt_1',
        '/clinic/patients/pt_1',
        '/clinic/queue/doctor',
        '/clinic/doctors/new',
        '/clinic/staff/new',
        '/clinic/branches/new',
        '/clinic/billing/invoices/new',
        '/clinic/billing/tax-rules',
        '/clinic/notifications/settings',
        '/clinic/profile',
        '/clinic/import/patients',
        '/clinic/reports/appointments',
      ]) {
        await go(t, path);
        await check(path);
      }
      // Day / Week / Month / List views of the appointments page.
      await go(t, '/clinic/appointments');
      final segments = find.byWidgetPredicate(
        (w) => w is SegmentedButton<String>,
      );
      for (final view in ['week', 'month', 'list', 'day']) {
        final label = find.descendant(
          of: segments,
          matching: find.byType(Text),
        );
        final index = ['day', 'week', 'month', 'list'].indexOf(view);
        await t.tap(label.at(index));
        await t.pumpAndSettle();
        await check('/clinic/appointments ($view)');
      }

      expect(
        problems,
        isEmpty,
        reason: problems.entries
            .map((e) => '${e.key}:\n  ${e.value.join('\n  ')}')
            .join('\n'),
      );
    });
  }
}
