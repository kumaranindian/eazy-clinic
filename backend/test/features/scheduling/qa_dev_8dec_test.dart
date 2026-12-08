import 'dart:convert';

import 'package:test/test.dart';

import '../../support/platform_http_fixtures.dart';
import '../../support/scheduling_fixtures.dart';

/// Regressions for the dev QA report of 8 Dec 2026: the branch doctor list,
/// doctor leave shown as a branch holiday, the appointment list paging, and
/// appointment types limited to specialities or doctors.
void main() {
  late PlatformHarness h;
  late Clinic c;

  setUp(() async {
    h = PlatformHarness();
    c = Clinic(h);
    await c.init();
  });

  Future<(int, Map<String, Object?>)> get(
    String path, {
    String uid = 'owner',
  }) async {
    final r = await h.call('GET', path, uid: uid);
    return (
      r.statusCode,
      jsonDecode(await r.readAsString()) as Map<String, Object?>,
    );
  }

  Future<List<Map<String, Object?>>> list(
    String path, {
    String uid = 'owner',
  }) async {
    final (status, body) = await get(path, uid: uid);
    expect(status, 200, reason: '$path: $body');
    return (body['data']! as List).cast<Map<String, Object?>>();
  }

  /// A doctor created without a branch, as on dev, then assigned with
  /// "Assign to branch".
  Future<String> unassignedDoctor(
    String n, {
    String specialty = 'General Medicine',
  }) async {
    final r = await h.call(
      'POST',
      '/doctors',
      uid: 'owner',
      body: {
        'fullName': 'Dr Extra $n',
        'email': 'extra$n@gv.test',
        'phone': '98765440${n.padLeft(2, '0')}',
        'registrationNumber': 'TN/2015/5$n',
        'registrationCouncil': 'Tamil Nadu Medical Council',
        'specialty': specialty,
      },
    );
    final text = await r.readAsString();
    expect(r.statusCode, 201, reason: text);
    return ((jsonDecode(text) as Map)['data'] as Map)['doctorId']! as String;
  }

  group('bug 1: doctors of a branch', () {
    test(
      'doctors assigned after creation are listed; unassigning removes them',
      () async {
        final two = await unassignedDoctor('2');
        final three = await unassignedDoctor('3');
        final path = '/doctors?limit=100&status=active&branchId=${c.br}';
        expect(
          await list(path),
          hasLength(1),
          reason: 'only the fixture doctor',
        );

        for (final d in [two, three]) {
          await h.actOk(
            'owner',
            '/doctors/$d/branches',
            status: 201,
            body: {'branchId': c.br},
          );
        }
        for (final uid in ['owner', 'recep', 'admin']) {
          final ids = (await list(path, uid: uid)).map((d) => d['doctorId']);
          expect(ids, unorderedEquals([c.doc, two, three]), reason: uid);
        }

        await h.actOk(
          'owner',
          '/doctors/$two/branches/${c.br}',
          method: 'DELETE',
        );
        final ids = (await list(path)).map((d) => d['doctorId']);
        expect(ids, unorderedEquals([c.doc, three]));
      },
    );
  });

  group('bug 2: leave and branch holidays', () {
    Future<String> exception(
      String type,
      String date, {
      String? doctor,
    }) async =>
        (await h.actOk(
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
              },
            ))['exceptionId']!
            as String;

    test('each record is listed in exactly one section', () async {
      final personal = await exception(
        'personal_leave',
        '2026-06-04',
        doctor: c.doc,
      );
      final sick = await exception('sick_leave', '2026-06-05', doctor: c.doc);
      final holiday = await exception('clinic_holiday', '2026-06-06');
      final closure = await exception('branch_closure', '2026-06-08');

      final branch = await list(
        '/schedule-exceptions?branchId=${c.br}&from=$today&scope=branch',
      );
      expect(
        branch.map((e) => e['exceptionId']),
        unorderedEquals([holiday, closure]),
      );

      final doctor = await list(
        '/doctors/${c.doc}/schedule-exceptions?from=$today',
      );
      expect(
        doctor.map((e) => e['exceptionId']),
        unorderedEquals([personal, sick]),
      );

      final scoped = await list(
        '/schedule-exceptions?branchId=${c.br}&from=$today&scope=doctor&doctorId=${c.doc}',
      );
      expect(
        scoped.map((e) => e['exceptionId']),
        unorderedEquals([personal, sick]),
      );

      // without a scope the branch query still returns everything (unchanged)
      expect(
        await list('/schedule-exceptions?branchId=${c.br}&from=$today'),
        hasLength(4),
      );
    });

    test('branch holidays apply to every doctor of the branch', () async {
      await exception('clinic_holiday', tuesday);
      final two = await h.newDoctor(
        'owner',
        branchIds: [c.br],
        name: 'Dr Two',
        n: '2',
      );
      await h.newSchedule('owner', two, c.br);
      expect(await h.freeSlots('recep', c.br, c.doc, tuesday), isEmpty);
      expect(await h.freeSlots('recep', c.br, two, tuesday), isEmpty);
    });

    test('cancel removes only that record, through its own route', () async {
      final leave = await exception(
        'personal_leave',
        '2026-06-04',
        doctor: c.doc,
      );
      final holiday = await exception('clinic_holiday', '2026-06-06');
      // a doctor's leave is not a branch record (the old mixed list's trap)
      expect(
        await h.act('owner', '/schedule-exceptions/$leave', method: 'DELETE'),
        404,
      );
      await h.actOk('owner', '/schedule-exceptions/$holiday', method: 'DELETE');
      // the cancelled holiday stays as history; nothing active is left
      final branch = await list(
        '/schedule-exceptions?branchId=${c.br}&from=$today&scope=branch',
      );
      expect(branch.single['exceptionId'], holiday);
      expect(branch.single['status'], 'cancelled');
      final left = await list(
        '/doctors/${c.doc}/schedule-exceptions?from=$today',
      );
      expect(left.single['exceptionId'], leave);
      expect(left.single['status'], 'active');
    });

    test('bad scope parameters are refused', () async {
      for (final q in [
        'scope=everything',
        'scope=doctor',
        'scope=branch&doctorId=${c.doc}',
      ]) {
        final (status, _) = await get(
          '/schedule-exceptions?branchId=${c.br}&$q',
        );
        expect(status, 400, reason: q);
      }
    });
  });

  group('bug 3: appointment list paging', () {
    test('a busy day pages through every booking exactly once', () async {
      final two = await h.newDoctor(
        'owner',
        branchIds: [c.br],
        name: 'Dr Two',
        n: '2',
      );
      await h.newSchedule('owner', two, c.br);
      var n = 0;
      for (final doctor in [c.doc, two]) {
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
          await h.bookOk(
            'recep',
            c.body(
              start: s,
              patientId: await c.morePatient(++n),
              extra: {'doctorId': doctor},
            ),
          );
        }
      }
      final seen = <String>[];
      String? cursor;
      do {
        final (status, body) = await get(
          '/appointments?branchId=${c.br}&from=$tuesday&to=$tuesday&limit=5${cursor == null ? '' : '&cursor=$cursor'}',
        );
        expect(status, 200);
        seen.addAll([
          for (final a in body['data']! as List)
            (a as Map)['appointmentId']! as String,
        ]);
        final page = (body['meta']! as Map)['page'] as Map?;
        cursor = page?['hasMore'] == true
            ? page!['nextCursor'] as String?
            : null;
      } while (cursor != null);
      expect(seen, hasLength(16));
      expect(seen.toSet(), hasLength(16), reason: 'no booking twice');
    });
  });

  group('bug 4: appointment types limited to specialities or doctors', () {
    Future<String> type(
      String name, {
      List<String>? specialities,
      List<String>? doctorIds,
    }) async =>
        (await h.actOk(
              'owner',
              '/appointment-types',
              status: 201,
              body: {
                'name': name,
                'durationMinutes': 30,
                'specialities': ?specialities,
                'doctorIds': ?doctorIds,
              },
            ))['typeId']!
            as String;

    Future<(int, Map<String, Object?>)> book(
      String typeId, {
      String start = '09:00',
      String? patient,
    }) async {
      final body = c.body(
        start: start,
        patientId: patient,
        extra: {'typeId': typeId},
      );
      final r = await h.call(
        'POST',
        '/appointments',
        uid: 'recep',
        body: body,
        headers: {'idempotency-key': 'k-$typeId-${start.replaceAll(':', '')}'},
      );
      return (
        r.statusCode,
        jsonDecode(await r.readAsString()) as Map<String, Object?>,
      );
    }

    test('the doctor only sees and books the types offered to them', () async {
      // c.doc is General Medicine
      final antenatal = await type(
        'Antenatal Check-up',
        specialities: ['Obstetrics & Gynaecology'],
      );
      final general = await type(
        'General Review',
        specialities: ['general medicine'],
      );
      final two = await h.newDoctor(
        'owner',
        branchIds: [c.br],
        name: 'Dr Two',
        n: '2',
      );
      final onlyTwo = await type('Minor Procedure', doctorIds: [two]);

      final offered = (await list(
        '/appointment-types?status=active&doctorId=${c.doc}',
      )).map((t) => t['typeId']);
      expect(offered, containsAll([c.type, general]));
      expect(offered, isNot(contains(antenatal)));
      expect(offered, isNot(contains(onlyTwo)));
      final forTwo = (await list(
        '/appointment-types?status=active&doctorId=$two',
      )).map((t) => t['typeId']);
      expect(forTwo, containsAll([c.type, onlyTwo]));

      // a direct API call cannot book what the picker hides
      final (status, body) = await book(antenatal);
      expect(status, 422);
      final issue =
          (body['error']! as Map).values.whereType<List<Object?>>().first.first
              as Map;
      expect(issue['field'], 'typeId');
      expect(issue['code'], 'not_offered_by_doctor');
      expect(
        '${issue['message']}',
        contains('Antenatal Check-up is not offered by'),
      );

      expect((await book(onlyTwo, start: '09:30')).$1, 422);
      // unrestricted and matching types still work
      expect((await book(c.type, start: '10:00')).$1, 201);
      expect(
        (await book(
          general,
          start: '10:30',
          patient: await c.morePatient(1),
        )).$1,
        201,
      );

      // the slot finder and walk-in refuse too
      final (slots, _) = await get(
        '/appointments/available-slots?branchId=${c.br}&doctorId=${c.doc}&date=$tuesday&typeId=$antenatal',
        uid: 'recep',
      );
      expect(slots, 422);
      final w = await h.call(
        'POST',
        '/appointments/walk-in',
        uid: 'recep',
        headers: {'idempotency-key': 'walk-antenatal'},
        body: {
          'patientId': c.patient,
          'doctorId': c.doc,
          'branchId': c.br,
          'typeId': antenatal,
        },
      );
      expect(w.statusCode, 422);
    });

    test(
      'existing bookings stay; their reschedule must use an offered type',
      () async {
        final procedure = await type('Minor Procedure');
        final booked = await h.bookOk(
          'recep',
          c.body(extra: {'typeId': procedure}),
        );
        final id = booked['appointmentId']! as String;
        // the type is limited afterwards to another speciality
        await h.actOk(
          'owner',
          '/appointment-types/$procedure',
          method: 'PATCH',
          body: {
            'specialities': ['Dermatology'],
          },
        );
        final kept = await h.actOk('recep', '/appointments/$id', method: 'GET');
        expect(kept['status'], 'confirmed');
        expect(kept['typeId'], procedure);

        final keep = await h.call(
          'POST',
          '/appointments/$id/reschedule',
          uid: 'recep',
          body: {
            'date': tuesday,
            'startTime': '11:00',
            'reason': 'Patient asked',
          },
        );
        expect(keep.statusCode, 422);
        final moved = await h.actOk(
          'recep',
          '/appointments/$id/reschedule',
          body: {
            'date': tuesday,
            'startTime': '11:00',
            'reason': 'Patient asked',
            'typeId': c.type,
          },
        );
        expect(moved['typeId'], c.type);
      },
    );

    test(
      'a type can be opened to all doctors again; unknown doctors are refused',
      () async {
        final t = await type(
          'Antenatal Check-up',
          specialities: ['Obstetrics & Gynaecology'],
        );
        await h.actOk(
          'owner',
          '/appointment-types/$t',
          method: 'PATCH',
          body: {'specialities': <String>[], 'doctorIds': <String>[]},
        );
        final again = await book(t);
        expect(again.$1, 201, reason: '${again.$2}');
        final r = await h.call(
          'POST',
          '/appointment-types',
          uid: 'owner',
          body: {
            'name': 'Ghost visit',
            'durationMinutes': 30,
            'doctorIds': ['doc_nobody'],
          },
        );
        expect(r.statusCode, 422);
      },
    );
  });
}
