import 'dart:convert';

import 'package:test/test.dart';

import '../../support/patient_fixtures.dart';
import '../../support/platform_http_fixtures.dart';
import '../../support/scheduling_fixtures.dart';

/// The clinic overview endpoints: `/front-desk/today` and `/front-desk/week`.
void main() {
  late PlatformHarness h;
  late Clinic c;
  var n = 0;

  setUp(() async {
    h = PlatformHarness();
    c = Clinic(h);
    n = 0;
    await c.init();
  });

  Future<String> book(String date, String start, {String? doctor}) async =>
      (await h.bookOk(
            'recep',
            c.body(
              date: date,
              start: start,
              patientId: await c.morePatient(++n),
              extra: doctor == null ? null : {'doctorId': doctor},
            ),
          ))['appointmentId']!
          as String;

  Future<void> exception(
    String type,
    String date, {
    String? doctor,
    Map<String, Object?>? extra,
  }) => h.actOk(
    'owner',
    doctor == null
        ? '/schedule-exceptions'
        : '/doctors/$doctor/schedule-exceptions',
    status: 201,
    body: {
      'branchId': c.br,
      'type': type,
      'startDate': date,
      'reason': 'Planned',
      ...?extra,
    },
  );

  Future<Map<String, Object?>> week({String uid = 'recep'}) =>
      h.actOk(uid, '/front-desk/week?branchId=${c.br}', method: 'GET');

  group('week', () {
    test('days, doctors today, coming up and what needs attention', () async {
      // clock: Monday 1 June 2026, 15:30 in Asia/Kolkata
      final two = await h.newDoctor(
        'owner',
        branchIds: [c.br],
        name: 'Dr Two',
        n: '2',
      );
      await h.newSchedule('owner', two, c.br);
      final idle = await h.newDoctor(
        'owner',
        branchIds: [c.br],
        name: 'Dr Idle',
        n: '3',
      );
      // Tuesday: every slot of the main doctor is taken, Dr Two is on leave
      for (final s in [
        '09:00',
        '09:30',
        '10:00',
        '10:30',
        '11:00',
        '11:30',
        '12:00',
        '12:30',
      ]) {
        await book(tuesday, s);
      }
      await exception('doctor_leave', tuesday, doctor: two);
      // Thursday: a booking, then both doctors go on leave (a clash)
      await book('2026-06-04', '09:00');
      await exception('doctor_leave', '2026-06-04', doctor: c.doc);
      await exception('doctor_leave', '2026-06-04', doctor: two);
      // Wednesday a holiday, Saturday closed, Sunday special hours
      await exception('clinic_holiday', wednesday);
      await exception('branch_closure', '2026-06-06');
      await exception(
        'special_working_day',
        sunday,
        doctor: c.doc,
        extra: {
          'sessions': [
            {'from': '10:00', 'to': '12:00'},
          ],
        },
      );
      // Friday: one booking, cancelled
      final fri = await book('2026-06-05', '09:00');
      await h.actOk(
        'recep',
        '/appointments/$fri/cancel',
        body: {'reason': 'Patient asked'},
      );
      // today Dr Two is away for an hour
      await exception(
        'personal_leave',
        today,
        doctor: two,
        extra: {'fullDay': false, 'fromTime': '10:00', 'toTime': '11:00'},
      );

      final w = await week();
      expect(w['from'], today);
      expect(w['to'], '2026-06-08');
      final days = (w['days']! as List).cast<Map<String, Object?>>();
      expect(days.map((d) => d['date']), [
        today,
        tuesday,
        wednesday,
        '2026-06-04',
        '2026-06-05',
        '2026-06-06',
        sunday,
        '2026-06-08',
      ]);
      expect(days.map((d) => d['state']), [
        'open',
        'open',
        'holiday',
        'leave',
        'open',
        'closed',
        'open',
        'open',
      ]);
      expect(days.map((d) => d['booked']), [0, 8, 0, 1, 0, 0, 0, 0]);
      expect(days[4]['cancelled'], 1);
      expect(days.map((d) => d['fullyBooked']), [
        false,
        true,
        false,
        false,
        false,
        false,
        false,
        false,
      ]);
      // today's slots are all past at 15:30: open, but nothing left to book
      expect(days[0]['freeSlots'], 0);

      final docs = {
        for (final d
            in (w['doctorsToday']! as List).cast<Map<String, Object?>>())
          d['doctorId']: d,
      };
      expect(docs[c.doc]!['state'], 'on_duty');
      expect(docs[c.doc]!['sessions'], [
        {'from': '09:00', 'to': '13:00'},
      ]);
      expect(docs[two]!['state'], 'on_duty');
      expect(docs[two]!['blocked'], [
        {'from': '10:00', 'to': '11:00'},
      ]);
      expect(docs[idle]!['state'], 'no_hours');

      final attention = w['attention']! as Map<String, Object?>;
      expect(attention['clashingAppointments'], 1);
      expect(
        (attention['doctorsWithoutSchedule']! as List).map(
          (d) => (d as Map)['doctorId'],
        ),
        [idle],
      );

      final up = (w['comingUp']! as List).cast<Map<String, Object?>>();
      expect(
        up.map((e) => '${e['date']} ${e['type']}'),
        containsAllInOrder([
          '$today personal_leave',
          '$tuesday doctor_leave',
          '$tuesday fully_booked',
          '$wednesday clinic_holiday',
          '2026-06-06 branch_closure',
          '$sunday special_working_day',
        ]),
      );
      final leave = up.firstWhere((e) => e['date'] == tuesday);
      expect(leave['doctorName'], 'Dr Two');
      expect(up.where((e) => e['date'] == '2026-06-04'), hasLength(2));
      // names and times only
      expect(w.toString(), isNot(contains('phone')));
    });

    test('validation and permissions', () async {
      expect(await h.status('GET', '/front-desk/week', uid: 'recep'), 400);
      expect(
        await h.status(
          'GET',
          '/front-desk/week?branchId=${c.br}&days=40',
          uid: 'recep',
        ),
        400,
      );
      expect(
        await h.status(
          'GET',
          '/front-desk/week?branchId=br_nope',
          uid: 'owner',
        ),
        anyOf(403, 404),
      );
      expect(
        await h.status('GET', '/front-desk/week?branchId=${c.br}', uid: 'acct'),
        403,
      );
    });
  });

  group('today', () {
    test('today\'s appointments in time order with the clock', () async {
      await book(tuesday, '10:00');
      await book(tuesday, '09:00');
      final x = await book(tuesday, '09:30');
      await h.actOk(
        'recep',
        '/appointments/$x/cancel',
        body: {'reason': 'Patient asked'},
      );
      h.clock.now = DateTime.utc(2026, 6, 2, 3, 0); // Tuesday 08:30 IST
      final d = await h.actOk(
        'recep',
        '/front-desk/today?branchId=${c.br}',
        method: 'GET',
      );
      expect(d['date'], tuesday);
      expect(d['now'], '08:30');
      expect(d['timezone'], 'Asia/Kolkata');
      expect(d['checkInEarlyMinutes'], 120);
      final list = (d['appointments']! as List).cast<Map<String, Object?>>();
      expect(list.map((a) => a['startTime']), ['09:00', '09:30', '10:00']);
      expect(list.map((a) => a['status']), [
        'confirmed',
        'cancelled',
        'confirmed',
      ]);
      expect(list.first['doctorName'], isNotNull);
      expect(list.first['typeName'], isNotNull);
      expect(d.toString(), isNot(contains('phone')));
      expect(await h.status('GET', '/front-desk/today', uid: 'recep'), 400);
    });
  });

  group('related fixes', () {
    test('doctors of a branch: every active assigned doctor', () async {
      for (final i in ['2', '3']) {
        await h.newDoctor('owner', branchIds: [c.br], name: 'Dr $i', n: i);
      }
      final other = await h.newBranch('owner', code: 'SEC');
      await h.newDoctor('owner', branchIds: [other], name: 'Dr Away', n: '4');
      for (final uid in ['owner', 'recep']) {
        final r = await h.call(
          'GET',
          '/doctors?status=active&branchId=${c.br}&limit=100',
          uid: uid,
        );
        expect(r.statusCode, 200, reason: uid);
        final list =
            (jsonDecode(await r.readAsString()) as Map)['data']! as List;
        expect(list, hasLength(3), reason: uid);
      }
    });

    test('entitlements report plan usage', () async {
      final e = await h.actOk(
        'owner',
        '/tenants/current/entitlements',
        method: 'GET',
      );
      final usage = e['usage']! as Map<String, Object?>;
      expect(usage['max_doctors'], 1);
      expect(usage['max_branches'], 1);
      expect(usage['max_patients'], 1);
      expect(usage.keys, containsAll(['max_staff']));
    });
  });
}
