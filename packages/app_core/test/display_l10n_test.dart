import 'package:app_core/app_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
  });
  tearDown(RegionalDisplay.reset);

  group('calendar dates and clock times', () {
    test('English keeps a readable date and the 24-hour clock', () {
      RegionalDisplay.update(language: 'en', countryCode: 'IN');
      expect(RegionalDisplay.shortDate('2026-12-08'), '8 Dec 2026');
      expect(RegionalDisplay.dayMonth('2026-12-08'), '8 Dec');
      expect(RegionalDisplay.weekdayShort('2026-12-08'), 'Tue');
      expect(RegionalDisplay.monthYear('2026-12-08'), 'December 2026');
      expect(RegionalDisplay.clock('17:00'), '17:00');
      expect(RegionalDisplay.clockRange('17:00', '17:15'), '17:00–17:15');
    });

    test('Tamil and Hindi use their month names', () {
      RegionalDisplay.update(language: 'ta', countryCode: 'IN');
      expect(RegionalDisplay.monthYear('2026-12-08'), contains('டிசம்பர்'));
      RegionalDisplay.update(language: 'hi', countryCode: 'IN');
      expect(RegionalDisplay.monthYear('2026-12-08'), contains('दिसंबर'));
    });

    test('Arabic uses Arabic month names with Latin digits, any country', () {
      for (final country in ['AE', 'EG', 'IN', 'SA']) {
        RegionalDisplay.update(language: 'ar', countryCode: country);
        final date = RegionalDisplay.shortDate('2026-12-08');
        expect(date, contains('ديسمبر'), reason: country);
        expect(date, contains('2026'), reason: country);
        expect(
          RegionalDisplay.number(1234567),
          isNot(contains(RegExp('[٠-٩]'))),
          reason: country,
        );
        expect(RegionalDisplay.clock('17:05'), contains('17'));
        expect(RegionalDisplay.clock('17:05'), contains('05'));
      }
    });

    test('bad input never throws', () {
      expect(RegionalDisplay.shortDate(null), '—');
      expect(RegionalDisplay.shortDate('not a date'), '—');
      expect(RegionalDisplay.clock(null), '—');
      expect(RegionalDisplay.clock('soon'), 'soon');
    });
  });

  group('labels for API values', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final ta = lookupAppLocalizations(const Locale('ta'));
    final ar = lookupAppLocalizations(const Locale('ar'));

    test('every backend status the clinic UI shows has a label', () {
      const wire = [
        'pending', 'confirmed', 'checked_in', 'in_progress', 'completed', //
        'cancelled', 'rescheduled', 'no_show', 'waiting', 'called',
        'active', 'inactive', 'suspended', 'invited', 'revoked', 'draft',
        'finalized', 'partially_paid', 'paid', 'overdue', 'refunded',
        'partially_refunded', 'requested', 'approved', 'rejected',
        'processing', 'failed', 'sample_pending', 'sample_collected',
        'verification_pending', 'verified', 'published', 'queued', 'sent',
        'delivered', 'under_review', 'trial', 'past_due', 'expired',
      ];
      for (final w in wire) {
        // A real translation, not the humanized English fallback.
        expect(statusLabel(ta, w), isNot(statusLabel(en, w)), reason: w);
        expect(statusLabel(ar, w), isNot(statusLabel(en, w)), reason: w);
      }
    });

    test('English labels read like before (humanized wire values)', () {
      expect(statusLabel(en, 'checked_in'), 'Checked in');
      expect(
        statusLabel(en, 'configuration_required'),
        'Configuration required',
      );
      expect(statusLabel(en, 'something_new'), 'Something new');
    });

    test('roles and sex', () {
      expect(memberRoleLabel(en, 'clinic_owner'), 'Clinic owner');
      expect(memberRoleLabel(ar, 'clinic_owner'), 'مالك العيادة');
      expect(memberRoleLabel(en, 'custom_role'), 'Custom role');
      expect(sexLabel(en, 'female'), 'Female');
      expect(en.ageSex(7, sexLabel(en, 'female')), '7 y · Female');
      expect(ta.ageSex(7, sexLabel(ta, 'female')), '7 வயது · பெண்');
    });

    test('Arabic counts use the right plural form', () {
      expect(ar.unreadCount(0), isNot(ar.unreadCount(1)));
      expect(ar.unreadCount(2), isNot(ar.unreadCount(3)));
      expect(en.unreadCount(3), '3 unread');
    });
  });

  group('left-to-right tokens', () {
    Future<String> render(WidgetTester tester, TextDirection dir) async {
      late String out;
      await tester.pumpWidget(
        Directionality(
          textDirection: dir,
          child: Builder(
            builder: (context) {
              out = context.ltr('MRN-000029');
              return const SizedBox();
            },
          ),
        ),
      );
      return out;
    }

    testWidgets('unchanged in left-to-right text', (tester) async {
      expect(await render(tester, TextDirection.ltr), 'MRN-000029');
    });

    testWidgets('isolated in right-to-left text', (tester) async {
      final out = await render(tester, TextDirection.rtl);
      expect(out.codeUnits.first, 0x2066);
      expect(out.codeUnits.last, 0x2069);
      expect(out.substring(1, out.length - 1), 'MRN-000029');
    });
  });
}
