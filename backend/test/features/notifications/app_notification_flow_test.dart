import 'dart:convert';

import 'package:backend/features/notifications/notification_core.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';

import '../../support/notification_fixtures.dart';
import '../../support/patient_fixtures.dart';
import '../../support/platform_http_fixtures.dart';
import '../../support/portal_fixtures.dart';
import '../../support/scheduling_fixtures.dart';

/// ADR 118: what the clinic does reaches the patient's and the doctor's
/// phones at once, as a notification-bar message that opens the right screen.
void main() {
  late PlatformHarness h;
  late PortalClinic p;
  late MockFcm fcm;

  const patientToken = 'tok-patient-aaaaaaaaaaaaaaaaaa';
  const doctorToken = 'tok-doctor-bbbbbbbbbbbbbbbbbbb';

  setUp(() async {
    fcm = MockFcm();
    h = PlatformHarness(fcm: fcm);
    p = PortalClinic(h);
    await p.init();
    await h.okData(
      h.call(
        'POST',
        '/patient/devices',
        uid: 'asha',
        body: {
          'deviceId': 'device-asha-01',
          'token': patientToken,
          'platform': 'android',
        },
      ),
      status: 201,
    );
    await h.okData(
      h.call(
        'POST',
        '/notifications/devices',
        uid: 'docuser',
        body: {
          'deviceId': 'device-doctor-01',
          'token': doctorToken,
          'platform': 'android',
        },
      ),
      status: 201,
    );
  });

  Iterable<
    ({String token, String title, String body, Map<String, String> data})
  >
  pushesTo(String token) => fcm.sent.where((s) => s.token == token);

  Iterable<Map<String, Object?>> doctorInbox() =>
      h.docsOf('notifications').where((n) => n['recipientUid'] == 'docuser');

  group('a booking made at the front desk', () {
    test('reaches the patient and the doctor at once', () async {
      final a = await h.bookOk('recep', p.k.c.body());
      final id = a['appointmentId']! as String;

      // patient: inbox entry and a push that opens the appointment
      expect(
        h
            .docsOf('patient_notifications')
            .where((n) => n['accountId'] == p.accountId)
            .map((n) => n['category']),
        ['appointment_booked'],
      );
      final toPatient = pushesTo(patientToken).single;
      expect(toPatient.title, 'Appointment booked');
      expect(toPatient.data['type'], 'appointment_booked');
      expect(toPatient.data['resourceType'], 'appointment');
      expect(toPatient.data['resourceId'], id);
      expect(toPatient.data['clinicId'], p.tid);

      // doctor: their own inbox and push, without patient details
      expect(doctorInbox().map((n) => n['category']), ['appointment_booked']);
      final toDoctor = pushesTo(doctorToken).single;
      expect(toDoctor.title, 'New appointment');
      expect(toDoctor.data['resourceId'], id);
      final text = '${toDoctor.title} ${toDoctor.body}';
      expect(text.contains('Asha'), isFalse);
      expect(text.contains('MRN'), isFalse);
    });

    test('a replayed request notifies nobody twice', () async {
      final body = p.k.c.body();
      await h.okData(
        h.call(
          'POST',
          '/appointments',
          uid: 'recep',
          headers: {'idempotency-key': 'same-key-0001'},
          body: body,
        ),
        status: 201,
      );
      await h.okData(
        h.call(
          'POST',
          '/appointments',
          uid: 'recep',
          headers: {'idempotency-key': 'same-key-0001'},
          body: body,
        ),
      );
      expect(pushesTo(patientToken), hasLength(1));
      expect(pushesTo(doctorToken), hasLength(1));
    });

    test('moving and cancelling tell both of them', () async {
      final a = await h.bookOk('recep', p.k.c.body());
      final id = a['appointmentId']! as String;
      await h.actOk(
        'recep',
        '/appointments/$id/cancel',
        body: {'reason': 'Doctor unavailable'},
      );
      expect(
        pushesTo(patientToken).map((s) => s.data['type']),
        contains('appointment_cancelled'),
      );
      expect(
        pushesTo(doctorToken).map((s) => s.data['type']),
        contains('appointment_cancelled'),
      );
    });

    test('a walk-in gets their token on the phone', () async {
      h.clock.now = DateTime.utc(2026, 6, 2, 4, 40); // Tuesday 10:10 IST
      final a = await h.okData(
        h.call(
          'POST',
          '/appointments/walk-in',
          uid: 'recep',
          headers: {'idempotency-key': 'walk-key-0001'},
          body: {
            'patientId': p.patientId,
            'doctorId': p.doctor,
            'branchId': p.br,
            'typeId': p.type,
          },
        ),
        status: 201,
      );
      expect(a['patientId'], p.patientId);
      expect(
        pushesTo(patientToken).map((s) => s.data['type']),
        contains('token_generated'),
      );
      expect(
        pushesTo(doctorToken).map((s) => s.title),
        contains('Patient checked in'),
      );
    });
  });

  group('a booking made in the patient app', () {
    test('tells the doctor, and a cancel too', () async {
      final a = await p.book();
      final id = a['appointmentId']! as String;
      expect(doctorInbox().map((n) => n['category']), ['appointment_booked']);
      expect(pushesTo(doctorToken).single.data['resourceId'], id);
      await h.okData(
        h.call(
          'POST',
          '/patient/clinics/${p.tid}/appointments/$id/cancel',
          uid: 'asha',
          body: {'reason': 'Feeling better'},
        ),
      );
      expect(
        doctorInbox().map((n) => n['category']),
        containsAll(['appointment_booked', 'appointment_cancelled']),
      );
    });
  });

  test('nobody is told about a change they made themselves', () async {
    final hub = h.clinic.hub;
    final ev = await hub.emit(
      tenantId: p.tid,
      type: 'appointment_cancelled',
      dedupeKey: 'self-test',
      staffDoctorId: p.doctor,
      actorUid: 'docuser',
      resourceType: 'appointment',
      resourceId: 'apt_x',
      fallbackTitle: 'Appointment cancelled',
      fallbackBody: 'Open the app for details.',
    );
    await hub.processNow(p.tid, ev);
    expect(doctorInbox(), isEmpty);
    expect(pushesTo(doctorToken), isEmpty);
  });

  test('the FCM message uses the apps\' notification channel', () async {
    late Map<String, Object?> sent;
    final sender = HttpFcmSender(
      projectId: 'demo',
      client: MockClient((http.Request r) async {
        sent = jsonDecode(r.body) as Map<String, Object?>;
        return http.Response('{"name":"projects/demo/messages/1"}', 200);
      }),
    );
    final res = await sender.send(
      token: 'tok',
      title: 'Appointment booked',
      body: 'Open the app for details.',
      data: const {'type': 'appointment_booked'},
    );
    expect(res.outcome, 'accepted');
    final message = sent['message']! as Map<String, Object?>;
    final android = message['android']! as Map<String, Object?>;
    expect(android['priority'], 'high');
    expect(
      (android['notification']! as Map)['channel_id'],
      fcmAndroidChannelId,
    );
    expect(message['notification'], {
      'title': 'Appointment booked',
      'body': 'Open the app for details.',
    });
  });
}
