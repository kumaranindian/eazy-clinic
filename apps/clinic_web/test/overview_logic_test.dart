import 'package:app_core/app_core.dart' show RegionalDisplay;
import 'package:clinic_web/features/dashboard/overview_logic.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, Object?> appt(
  String time, {
  String status = 'confirmed',
  String source = 'reception',
  String? token,
  String name = 'Patient',
}) => {
  'appointmentId': 'apt_$time',
  'startTime': time,
  'status': status,
  'source': source,
  'tokenDisplay': token,
  'patientName': name,
  'typeName': 'Consultation',
  'doctorName': 'Dr Arun Kumar',
};

Map<String, Object?> day(
  String date, {
  String state = 'open',
  int booked = 0,
  bool full = false,
}) => {'date': date, 'state': state, 'booked': booked, 'fullyBooked': full};

void main() {
  // Dates and times are formatted with the locale's intl data.
  setUpAll(RegionalDisplay.ensureInitialized);

  group('KPIs', () {
    final list = [
      appt('17:00', name: 'Kumaresan A'),
      appt('17:20'),
      appt('18:00', status: 'checked_in'),
      appt('18:40', status: 'pending'),
      appt('19:20', status: 'checked_in', source: 'walk_in', token: 'A001'),
      appt('19:20', status: 'cancelled', name: 'Ravi'),
      appt('19:40', status: 'rescheduled'),
    ];

    test('counts leave out cancelled and rescheduled bookings', () {
      final k = todayKpis(list, now: '16:30');
      expect(k.total, 5);
      expect(k.booked, 4);
      expect(k.walkIns, 1);
      expect(k.cancelled, 1);
    });

    test('next patient: the first still to arrive from now on', () {
      expect(todayKpis(list, now: '16:30').next!['patientName'], 'Kumaresan A');
      // 17:20 is next once 17:00 has started; a checked-in 18:00 is not
      expect(todayKpis(list, now: '17:05').next!['startTime'], '17:20');
      expect(todayKpis(list, now: '18:30').next!['startTime'], '18:40');
      expect(todayKpis(list, now: '20:00').next, isNull);
    });

    test('latest walk-in carries its token', () {
      final k = todayKpis(list, now: '16:30');
      expect(k.latestWalkIn!['tokenDisplay'], 'A001');
      expect(todayKpis([appt('09:00')], now: '08:00').latestWalkIn, isNull);
    });

    test('collected sums completed payments only', () {
      expect(
        collected([
          {'amount': 50000, 'status': 'completed'},
          {'amount': 25050, 'status': 'completed'},
          {'amount': 99900, 'status': 'voided'},
        ]),
        75050,
      );
      expect(collected(const []), 0);
    });

    test('labels', () {
      expect(countLabel(3), '3');
      expect(countLabel(100), '100+');
      expect(plural(1, 'invoice'), '1 invoice');
      expect(plural(2, 'invoice'), '2 invoices');
      expect(greeting(9), 'Good morning');
      expect(greeting(13), 'Good afternoon');
      expect(greeting(19), 'Good evening');
      expect(firstName('Karthikeyan R'), 'Karthikeyan');
      expect(firstName(null), '');
      expect(longDate('2026-12-08'), 'Tue, 8 Dec 2026');
      expect(shortDate('2026-12-11'), '11 Dec');
      expect(barLabel('2026-12-08'), 'Tue 8');
    });
  });

  group('schedule chips', () {
    RowStatus s(Map<String, Object?> a, {String now = '14:30'}) =>
        scheduleStatus(a, now: now, checkInEarly: 120);

    test('before the check-in window: when check-in opens', () {
      final r = s(appt('17:00'));
      expect(r.label, 'Check-in 15:00');
      expect(r.tone, EcStatusTone.info);
    });

    test('inside the window: confirmed', () {
      expect(s(appt('17:00'), now: '15:00').label, 'Confirmed');
      expect(s(appt('16:00')).label, 'Confirmed');
    });

    test('every state', () {
      expect(s(appt('17:00', status: 'checked_in')).tone, EcStatusTone.success);
      expect(s(appt('17:00', status: 'checked_in')).label, 'Checked in');
      final walkIn = s(
        appt('19:20', status: 'checked_in', source: 'walk_in', token: 'A001'),
      );
      expect((walkIn.label, walkIn.tone), ('Walk-in', EcStatusTone.error));
      final cancelled = s(appt('19:20', status: 'cancelled'));
      expect(cancelled.label, 'Cancelled');
      expect(cancelled.tone, EcStatusTone.neutral);
      expect(cancelled.muted, isTrue);
      expect(s(appt('10:00', status: 'no_show')).label, 'No-show');
      expect(s(appt('10:00', status: 'no_show')).tone, EcStatusTone.neutral);
      expect(s(appt('10:00', status: 'completed')).label, 'Completed');
      expect(s(appt('10:00', status: 'in_progress')).label, 'In consultation');
      expect(s(appt('17:00', status: 'pending')).label, 'Pending');
    });

    test('detail line: type and doctor, the token for walk-ins', () {
      expect(scheduleDetail(appt('17:00')), 'Consultation · Dr Arun Kumar');
      expect(
        scheduleDetail(
          appt('19:20', status: 'checked_in', source: 'walk_in', token: 'A001'),
        ),
        'Consultation · Walk-in token A001',
      );
      expect(
        scheduleDetail(appt('19:20', status: 'cancelled')),
        'Cancelled · Consultation',
      );
    });
  });

  group('doctors today', () {
    test('chips and hours', () {
      final on = {
        'state': 'on_duty',
        'specialty': 'Paediatrics',
        'sessions': [
          {'from': '17:00', 'to': '20:00'},
        ],
        'blocked': [
          {'from': '18:00', 'to': '18:30'},
        ],
      };
      expect(doctorStatus(on).label, 'On duty');
      expect(doctorStatus(on).tone, EcStatusTone.success);
      expect(doctorDetail(on), 'Paediatrics · 17:00–20:00 · away 18:00–18:30');
      expect(doctorStatus({'state': 'on_leave'}).tone, EcStatusTone.warning);
      expect(doctorStatus({'state': 'no_hours'}).label, 'No hours set');
      expect(doctorStatus({'state': 'off_today'}).label, 'Off today');
      expect(
        doctorDetail({
          'state': 'off_today',
          'specialty': 'ENT',
          'reason': 'clinic_holiday',
        }),
        'ENT · Clinic holiday',
      );
    });
  });

  group('coming up', () {
    test('leave, holidays, special hours and full days', () {
      expect(
        comingUpLine({
          'date': '2026-12-11',
          'type': 'doctor_leave',
          'doctorId': 'd',
          'doctorName': 'Dr. Arun',
          'fullDay': false,
          'fromTime': '09:00',
          'toTime': '11:00',
        }),
        ('11 Dec', 'Dr. Arun on leave 09:00–11:00'),
      );
      expect(
        comingUpLine({
          'date': '2026-12-12',
          'endDate': '2026-12-12',
          'type': 'clinic_holiday',
          'fullDay': true,
        }),
        ('12 Dec', 'Clinic holiday'),
      );
      expect(
        comingUpLine({
          'date': '2026-12-14',
          'endDate': '2026-12-16',
          'type': 'sick_leave',
          'doctorId': 'd',
          'doctorName': 'Dr. Arun',
          'fullDay': true,
        }).$2,
        'Dr. Arun on sick leave until 16 Dec',
      );
      expect(
        comingUpLine({
          'date': '2026-12-15',
          'type': 'special_working_day',
          'doctorId': 'd',
          'doctorName': 'Dr. Arun',
          'sessions': [
            {'from': '10:00', 'to': '12:00'},
          ],
          'fullyBooked': true,
        }).$2,
        'Dr. Arun: special hours 10:00–12:00 · fully booked',
      );
      expect(comingUpLine({'date': '2026-12-10', 'type': 'fully_booked'}), (
        '10 Dec',
        'Fully booked',
      ));
    });
  });

  group('week bars', () {
    final days = [
      day('2026-12-08', booked: 5),
      day('2026-12-09', booked: 20),
      day('2026-12-10', booked: 10),
      day('2026-12-11', booked: 1),
      day('2026-12-12', state: 'holiday'),
      day('2026-12-13', state: 'closed'),
      day('2026-12-14', state: 'leave', booked: 2),
      day('2026-12-15', booked: 6, full: true),
    ];
    // Built after setUpAll has loaded the date data.
    late final bars = weekBars(days, today: '2026-12-08');

    test('heights follow the busiest open day', () {
      expect(bars.map((b) => b.label), [
        'Tue 8',
        'Wed 9',
        'Thu 10',
        'Fri 11',
        'Sat 12',
        'Sun 13',
        'Mon 14',
        'Tue 15',
      ]);
      expect(bars[1].fraction, 1);
      expect(bars[0].fraction, 0.25);
      expect(bars[2].fraction, 0.5);
    });

    test('holiday, closed and leave days are a baseline with their reason', () {
      expect(bars.map((b) => b.closedLabel), [
        null,
        null,
        null,
        null,
        'Holiday',
        'Closed',
        'Leave',
        null,
      ]);
      // a leave day with clashing bookings still draws no bar
      expect(bars[6].fraction, 0);
      expect(bars[6].count, 2);
    });

    test('today and fully booked days are marked', () {
      expect(bars.where((b) => b.isToday).single.date, '2026-12-08');
      expect(bars.where((b) => b.fullyBooked).single.date, '2026-12-15');
    });

    test('an empty week has flat bars', () {
      final flat = weekBars([day('2026-12-08')], today: '2026-12-08');
      expect(flat.single.fraction, 0);
    });
  });

  group('needs attention', () {
    const all = {
      ClinicPermission.clinicUpdate,
      ClinicPermission.availabilityManage,
      ClinicPermission.appointmentsView,
      ClinicPermission.billingView,
    };

    test('only the rows that apply, with their links', () {
      final rows = attentionRows(
        permissions: all,
        verificationStatus: 'pending',
        doctorsWithoutSchedule: 2,
        clashes: 1,
        drafts: 1,
      );
      expect(rows.map((r) => r.id), ['verify', 'hours', 'clashes', 'drafts']);
      expect(rows[1].title, "2 doctors can't be booked");
      expect(rows[2].route, '/clinic/appointments?attention=1');
      expect(rows[3].route, '/clinic/billing/invoices?status=draft');
      expect(
        attentionRows(
          permissions: all,
          verificationStatus: 'verified',
          doctorsWithoutSchedule: 0,
          clashes: 0,
          drafts: 0,
        ),
        isEmpty,
      );
    });

    test('rows the user cannot act on are hidden', () {
      final rows = attentionRows(
        permissions: {ClinicPermission.billingView},
        verificationStatus: 'pending',
        doctorsWithoutSchedule: 2,
        clashes: 3,
        drafts: 100,
      );
      expect(rows.map((r) => r.id), ['drafts']);
      expect(rows.single.title, '100+ draft invoices');
    });
  });

  group('plan usage', () {
    test('used of the limit; unlimited has no bar; at the limit', () {
      final rows = usageRows({
        'limits': {
          LimitKey.maxDoctors: 3,
          LimitKey.maxBranches: 1,
          LimitKey.maxPatients: null,
        },
        'usage': {
          LimitKey.maxDoctors: 3,
          LimitKey.maxBranches: 1,
          LimitKey.maxPatients: 50,
        },
      });
      expect(rows.map((r) => r.label), ['Doctors', 'Branches', 'Patients']);
      expect(rows[0].atLimit, isTrue);
      expect(rows[0].fraction, 1);
      expect(rows[2].limit, isNull);
      expect(rows[2].atLimit, isFalse);
      expect(usageRows({'limits': <String, Object?>{}}), isEmpty);
    });
  });
}
