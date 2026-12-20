// Clinic-provisioned login (ADR 117): the clinic adds a doctor, staff member
// or patient with an e-mail; the backend creates (or finds) the Firebase
// login, Firebase sends the set-password e-mail, and access activates on the
// first verified sign-in, or after the owner of an existing login accepts.
import 'dart:convert';

import 'package:common_models/common_models.dart';
import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

import '../../support/patient_fixtures.dart';
import '../../support/platform_http_fixtures.dart';
import 'doctor_test.dart' show doctorBody;
import 'staff_invitation_test.dart' show staffBody;

void main() {
  late PlatformHarness h;
  late String tid;
  late String b1;

  void setUpClinic({bool allowPatientSelfSignup = true}) {
    setUp(() async {
      h = PlatformHarness(allowPatientSelfSignup: allowPatientSelfSignup);
      h.user('root', role: PlatformRole.superAdmin);
      tid = await h.createClinic('owner', maxStaff: 5, maxDoctors: 5);
      b1 =
          (await h.okData(
                h.call(
                  'POST',
                  '/branches',
                  uid: 'owner',
                  body: branchBody(name: 'One', code: 'ONE'),
                ),
                status: 201,
              ))['branchId']!
              as String;
    });
  }

  /// Signs in as [uid] whose token carries [email] (a login the clinic
  /// created has its own uid and e-mail).
  Future<Response> signIn(
    String uid,
    String email, {
    bool verified = true,
    String path = '/auth/profile/initialize',
    String method = 'POST',
  }) => h.call(
    method,
    path,
    uid: uid,
    claims: {'email': email},
    emailVerified: verified,
  );

  Future<Map<String, Object?>> as(
    String uid,
    String email,
    String method,
    String path, {
    int status = 200,
    Object? body,
  }) async {
    final r = await h.call(
      method,
      path,
      uid: uid,
      claims: {'email': email},
      body: body,
    );
    final text = await r.readAsString();
    expect(r.statusCode, status, reason: text);
    final data = (jsonDecode(text) as Map)['data'];
    return data is Map ? data.cast<String, Object?>() : {'list': data};
  }

  String loginOf(String email) => h.authAdmin.byEmail[email]!.uid!;

  Future<Map<String, Object?>> inviteStaff(
    String email, {
    bool sendEmail = true,
  }) async =>
      (await h.okData(
            h.call(
              'POST',
              '/staff',
              uid: 'owner',
              body: {
                ...staffBody(name: 'Nina Nurse', email: email, branchIds: [b1]),
                'invite': true,
                'sendEmail': sendEmail,
              },
            ),
            status: 201,
          ))['invitation']!
          as Map<String, Object?>;

  group('doctors and staff', () {
    setUpClinic();

    test('new e-mail: login created, set-password e-mail sent, uid kept '
        'server-side', () async {
      final inv = await inviteStaff('nina@new.test');
      expect((inv['delivery']! as Map)['status'], 'email_sent');
      expect(inv['accountState'], 'new');
      expect(inv.containsKey('uid'), isFalse);
      expect(inv['activationPath'], startsWith('/activate?token=ecinv_'));
      expect(h.authAdmin.setupEmails, ['nina@new.test']);
      expect(h.authAdmin.byEmail['nina@new.test']!.hasPassword, isFalse);
    });

    test('the first verified sign-in activates access; an unverified one '
        'does not', () async {
      await inviteStaff('nina@new.test');
      final uid = loginOf('nina@new.test');

      final pending = await signIn(uid, 'nina@new.test', verified: false);
      expect(pending.statusCode, 200);
      expect(h.store.docs['tenants/$tid/members/$uid'], isNull);

      final res = await signIn(uid, 'nina@new.test');
      final session =
          (jsonDecode(await res.readAsString()) as Map)['data'] as Map;
      final memberships = session['memberships']! as List;
      expect(memberships, hasLength(1));
      expect((memberships.single as Map)['role'], 'nurse');
      final member = h.store.docs['tenants/$tid/members/$uid']!;
      expect(member['role'], 'nurse');
      expect(member['branchIds'], [b1]);
      expect(
        h.store.docs.values.where(
          (d) =>
              d['action'] == 'invitation.accepted' &&
              (d['after'] as Map?)?['via'] == 'login',
        ),
        isNotEmpty,
      );
    });

    test('session restore (after "I have verified") activates too', () async {
      await inviteStaff('nina@new.test');
      final uid = loginOf('nina@new.test');
      await signIn(uid, 'nina@new.test', verified: false);
      final res = await signIn(
        uid,
        'nina@new.test',
        method: 'GET',
        path: '/auth/session',
      );
      final session =
          (jsonDecode(await res.readAsString()) as Map)['data'] as Map;
      expect(session['memberships'], hasLength(1));
    });

    test('a doctor gets the doctor role and the linked profile', () async {
      final docId =
          (await h.okData(
                h.call(
                  'POST',
                  '/doctors',
                  uid: 'owner',
                  body: doctorBody(extra: {'email': 'ravi@new.test'}),
                ),
                status: 201,
              ))['doctorId']!
              as String;
      await h.call(
        'POST',
        '/doctors/$docId/branches',
        uid: 'owner',
        body: {'branchId': b1},
      );
      final inv = await h.okData(
        h.call('POST', '/invitations', uid: 'owner', body: {'doctorId': docId}),
        status: 201,
      );
      expect((inv['delivery']! as Map)['status'], 'email_sent');
      final uid = loginOf('ravi@new.test');
      await signIn(uid, 'ravi@new.test');
      expect(h.store.docs['tenants/$tid/members/$uid']!['role'], 'doctor');
      final doc = h.store.docs['tenants/$tid/doctors/$docId']!;
      expect(doc['uid'], uid);
      expect(doc['accountStatus'], 'linked');
    });

    test('a doctor without a branch is refused before any login is '
        'created', () async {
      final docId =
          (await h.okData(
                h.call(
                  'POST',
                  '/doctors',
                  uid: 'owner',
                  body: doctorBody(extra: {'email': 'early@new.test'}),
                ),
                status: 201,
              ))['doctorId']!
              as String;
      final res = await h.call(
        'POST',
        '/invitations',
        uid: 'owner',
        body: {'doctorId': docId},
      );
      expect(res.statusCode, 409);
      expect(h.authAdmin.byEmail.containsKey('early@new.test'), isFalse);
    });

    test(
      'existing login: nothing sent or changed; accept in the app',
      () async {
        h.user('meera');
        final inv = await inviteStaff('meera@example.test');
        expect((inv['delivery']! as Map)['status'], 'existing_login');
        expect(h.authAdmin.setupEmails, isEmpty);

        // signing in does not activate it on its own
        await signIn('meera', 'meera@example.test');
        expect(h.store.docs['tenants/$tid/members/meera'], isNull);

        final list = await as(
          'meera',
          'meera@example.test',
          'GET',
          '/me/invitations',
        );
        final items = list['list']! as List;
        expect(items, hasLength(1));
        final item = items.single as Map;
        expect(item['clinicName'], isNotNull);
        expect(item['role'], 'nurse');

        await as(
          'meera',
          'meera@example.test',
          'POST',
          '/me/invitations/$tid/${item['invitationId']}/accept',
        );
        expect(h.store.docs['tenants/$tid/members/meera']!['role'], 'nurse');
      },
    );

    test('decline frees the seat and resets the profile', () async {
      h.user('meera');
      final inv = await inviteStaff('meera@example.test');
      await as(
        'meera',
        'meera@example.test',
        'POST',
        '/me/invitations/$tid/${inv['invitationId']}/decline',
      );
      final staffDoc = h.store.docs['tenants/$tid/staff/${inv['subjectId']}']!;
      expect(staffDoc['status'], 'inactive');
      expect(staffDoc['seatSlot'], isNull);
      expect(
        h
            .store
            .docs['tenants/$tid/invitations/${inv['invitationId']}']!['status'],
        'declined',
      );
    });

    test('only the bound login can accept or decline', () async {
      h.user('meera');
      h.user('mallory');
      final inv = await inviteStaff('meera@example.test');
      for (final action in ['accept', 'decline']) {
        final r = await h.call(
          'POST',
          '/me/invitations/$tid/${inv['invitationId']}/$action',
          uid: 'mallory',
        );
        expect(r.statusCode, anyOf(400, 404), reason: action);
      }
      // even with the token and the right e-mail in a forged-looking claim
      final r = await h.call(
        'POST',
        '/invitations/accept',
        uid: 'mallory',
        claims: {'email': 'meera@example.test'},
        body: {'token': inv['inviteToken']},
      );
      expect(r.statusCode, 400);
      expect(h.store.docs['tenants/$tid/members/mallory'], isNull);
    });

    test(
      'sendEmail false: no e-mail, the activation link still works',
      () async {
        final inv = await inviteStaff('quiet@new.test', sendEmail: false);
        expect((inv['delivery']! as Map)['status'], 'not_sent');
        expect(h.authAdmin.setupEmails, isEmpty);
        expect(inv['inviteToken'], isNotNull);
      },
    );

    test('a failed e-mail is reported, never faked', () async {
      h.authAdmin.failSetupEmail = true;
      final inv = await inviteStaff('nina@new.test');
      expect((inv['delivery']! as Map)['status'], 'email_failed');
      expect(inv['emailStatus'], 'failed');
    });

    test('resend e-mails again only while no password is set', () async {
      final inv = await inviteStaff('nina@new.test');
      final id = inv['invitationId'];
      var again = await h.okData(
        h.call('POST', '/invitations/$id/resend', uid: 'owner'),
      );
      expect((again['delivery']! as Map)['status'], 'email_sent');
      expect(h.authAdmin.setupEmails, hasLength(2));

      await h.authAdmin.setPassword(loginOf('nina@new.test'), 'secret-123');
      again = await h.okData(
        h.call('POST', '/invitations/$id/resend', uid: 'owner'),
      );
      expect((again['delivery']! as Map)['status'], 'not_sent');
      expect(h.authAdmin.setupEmails, hasLength(2));
      // still activates automatically: the clinic created this login
      expect(again['accountState'], 'new');
    });

    test('an e-mail that already has access here is refused', () async {
      h.member('meera', tid, 'nurse');
      final r = await h.call(
        'POST',
        '/staff',
        uid: 'owner',
        body: {
          ...staffBody(email: 'meera@example.test', branchIds: [b1]),
          'invite': true,
        },
      );
      expect(r.statusCode, 409);
    });
  });

  group('activation link', () {
    setUpClinic();

    test('a new login chooses its first password once; then it is sign-in '
        'only', () async {
      final inv = await inviteStaff('nina@new.test', sendEmail: false);
      final token = inv['inviteToken']! as String;
      final uid = loginOf('nina@new.test');

      var info = await h.okData(
        h.call('GET', '/account-activation?token=$token'),
      );
      expect(info['next'], 'set_password');
      expect(info['email'], 'nina@new.test');
      expect(info.containsKey('uid'), isFalse);

      final weak = await h.call(
        'POST',
        '/account-activation',
        body: {'token': token, 'password': 'short'},
      );
      expect(weak.statusCode, 422);

      final set = await h.okData(
        h.call(
          'POST',
          '/account-activation',
          body: {'token': token, 'password': 'a-good-password'},
        ),
      );
      expect(set['next'], 'sign_in');
      expect(h.authAdmin.passwords[uid], 'a-good-password');

      // the link cannot set a password a second time
      final again = await h.call(
        'POST',
        '/account-activation',
        body: {'token': token, 'password': 'another-password'},
      );
      expect(again.statusCode, 409);
      expect(h.authAdmin.passwords[uid], 'a-good-password');
      info = await h.okData(h.call('GET', '/account-activation?token=$token'));
      expect(info['next'], 'sign_in');

      // the e-mail still has to be verified before access starts
      await signIn(uid, 'nina@new.test', verified: false);
      expect(h.store.docs['tenants/$tid/members/$uid'], isNull);
      await signIn(uid, 'nina@new.test');
      expect(h.store.docs['tenants/$tid/members/$uid'], isNotNull);
    });

    test('an existing login can never get a password from a link', () async {
      h.user('meera');
      final inv = await inviteStaff('meera@example.test');
      final token = inv['inviteToken']! as String;
      final info = await h.okData(
        h.call('GET', '/account-activation?token=$token'),
      );
      expect(info['next'], 'sign_in');
      final r = await h.call(
        'POST',
        '/account-activation',
        body: {'token': token, 'password': 'takeover-attempt'},
      );
      expect(r.statusCode, 409);
      expect(h.authAdmin.passwords, isEmpty);
    });

    test('bad, revoked or expired links all look the same', () async {
      final inv = await inviteStaff('nina@new.test');
      final token = inv['inviteToken']! as String;
      for (final t in ['nope', 'ecinv_${'x' * 40}', 'ecpat_${'y' * 40}']) {
        final r = await h.call('GET', '/account-activation?token=$t');
        expect(r.statusCode, 400, reason: t);
      }
      await h.call(
        'POST',
        '/invitations/${inv['invitationId']}/revoke',
        uid: 'owner',
      );
      expect(
        (await h.call('GET', '/account-activation?token=$token')).statusCode,
        400,
      );
    });
  });

  group('patients', () {
    setUpClinic(allowPatientSelfSignup: false);

    Future<String> patient({
      String? email = 'asha@new.test',
      String dob = '1990-05-14',
      String name = 'Asha Patil',
      String phone = '9876500001',
      Map<String, Object?>? guardian,
      Map<String, Object?>? extra,
    }) async =>
        (await h.okData(
              h.call(
                'POST',
                '/patients',
                uid: 'owner',
                body: patientBody(
                  b1,
                  email: email,
                  dob: dob,
                  name: name,
                  phone: phone,
                  guardian: guardian,
                  extra: extra,
                  consent: guardian == null
                      ? null
                      : consentBody(grantedBy: {'type': 'guardian'}),
                ),
              ),
              status: 201,
            ))['patientId']!
            as String;

    Future<Map<String, Object?>> grant(String pid, {int status = 201}) async {
      final r = await h.call('POST', '/patients/$pid/app-access', uid: 'owner');
      final text = await r.readAsString();
      expect(r.statusCode, status, reason: text);
      return status == 201
          ? ((jsonDecode(text) as Map)['data'] as Map).cast<String, Object?>()
          : const {};
    }

    test('new patient: e-mail sent; the first verified sign-in creates the '
        'account and links the record', () async {
      final pid = await patient();
      final g = await grant(pid);
      expect((g['delivery']! as Map)['status'], 'email_sent');
      expect(g['activationPath'], startsWith('/activate?token=ecpat_'));
      expect(g.containsKey('uid'), isFalse);
      expect(h.authAdmin.setupEmails, ['asha@new.test']);

      final uid = loginOf('asha@new.test');
      await signIn(uid, 'asha@new.test');

      final rec = h.store.docs['tenants/$tid/patients/$pid']!;
      expect(rec['patientAccountId'], startsWith('pa_'));
      final account =
          h.store.docs['patient_accounts/${rec['patientAccountId']}']!;
      expect(account['uid'], uid);
      expect(account['source'], 'clinic_provisioned');
      expect(account['displayName'], 'Asha Patil');
      final link = h.store.docs['patient_clinic_links/${tid}_$pid']!;
      expect(link['status'], 'linked');
      final view = await h.okData(
        h.call('GET', '/patients/$pid/app-access', uid: 'owner'),
      );
      expect(view['status'], 'accepted');
      // the patient sees the clinic through the normal portal path
      final links = await as(
        uid,
        'asha@new.test',
        'GET',
        '/patient-accounts/me/clinic-links',
      );
      expect(links, isNotEmpty);
    });

    test('existing EazyClinic login: approve in the app; nothing shared '
        'before', () async {
      h.user('asha');
      final pid = await patient(email: 'asha@example.test');
      final g = await grant(pid);
      expect((g['delivery']! as Map)['status'], 'existing_login');
      expect(h.authAdmin.setupEmails, isEmpty);

      await signIn('asha', 'asha@example.test');
      expect(
        h.store.docs['tenants/$tid/patients/$pid']!['patientAccountId'],
        isNull,
      );

      final pending = await as(
        'asha',
        'asha@example.test',
        'GET',
        '/me/patient-invitations',
      );
      final items = pending['list']! as List;
      expect(items, hasLength(1));
      expect((items.single as Map)['clinicName'], isNotNull);

      await as(
        'asha',
        'asha@example.test',
        'POST',
        '/me/patient-invitations/$tid/$pid/accept',
      );
      expect(
        h.store.docs['tenants/$tid/patients/$pid']!['patientAccountId'],
        isNotNull,
      );
    });

    test('declining leaves the record unlinked', () async {
      h.user('asha');
      final pid = await patient(email: 'asha@example.test');
      await grant(pid);
      await as(
        'asha',
        'asha@example.test',
        'POST',
        '/me/patient-invitations/$tid/$pid/decline',
      );
      expect(
        h.store.docs['tenants/$tid/patients/$pid']!['patientAccountId'],
        isNull,
      );
      final view = await h.okData(
        h.call('GET', '/patients/$pid/app-access', uid: 'owner'),
      );
      expect(view['status'], 'declined');
    });

    test('someone else cannot accept a patient invitation', () async {
      h.user('asha');
      h.user('mallory');
      final pid = await patient(email: 'asha@example.test');
      await grant(pid);
      final r = await h.call(
        'POST',
        '/me/patient-invitations/$tid/$pid/accept',
        uid: 'mallory',
        claims: {'email': 'asha@example.test'},
      );
      expect(r.statusCode, 400);
      expect(
        h.store.docs['tenants/$tid/patients/$pid']!['patientAccountId'],
        isNull,
      );
    });

    test(
      'children, records without e-mail and duplicates are refused',
      () async {
        final noEmail = await patient(
          email: null,
          name: 'Meena Shah',
          phone: '9876500055',
        );
        await grant(noEmail, status: 409);

        final child = await patient(
          email: 'kid@new.test',
          dob: '2020-01-01',
          name: 'Kiran Patil',
          phone: '9876500066',
          guardian: {
            'name': 'Parent Patil',
            'relationship': 'mother',
            'phone': '9876500009',
            'verificationMethod': 'government_id_sighted',
          },
        );
        await grant(child, status: 409);
        expect(h.authAdmin.byEmail.containsKey('kid@new.test'), isFalse);

        final first = await patient();
        await grant(first);
        // a different person, typed with the same e-mail by mistake
        final second = await patient(
          name: 'Ravi Kumar',
          phone: '9876500077',
          extra: {
            'duplicateReview': {
              'decision': 'confirmed_distinct',
              'reason': 'Shares an e-mail, other person',
              'reviewedPatientIds': [first],
            },
          },
        );
        await grant(second, status: 409);
        await grant(first, status: 409); // already pending: resend instead
      },
    );

    test('resend and revoke', () async {
      final pid = await patient();
      await grant(pid);
      final again = await h.okData(
        h.call('POST', '/patients/$pid/app-access/resend', uid: 'owner'),
      );
      expect((again['delivery']! as Map)['status'], 'email_sent');
      expect(h.authAdmin.setupEmails, hasLength(2));
      await h.okData(
        h.call('POST', '/patients/$pid/app-access/revoke', uid: 'owner'),
      );
      // a revoked grant never activates
      await signIn(loginOf('asha@new.test'), 'asha@new.test');
      expect(
        h.store.docs['tenants/$tid/patients/$pid']!['patientAccountId'],
        isNull,
      );
    });

    test('a patient activation link sets the first password', () async {
      final pid = await patient();
      final g = await grant(pid);
      final token = g['activationToken']! as String;
      final info = await h.okData(
        h.call('GET', '/account-activation?token=$token'),
      );
      expect(info['kind'], 'patient');
      expect(info['next'], 'set_password');
      await h.okData(
        h.call(
          'POST',
          '/account-activation',
          body: {'token': token, 'password': 'a-good-password'},
        ),
      );
      expect(
        h.authAdmin.passwords[loginOf('asha@new.test')],
        'a-good-password',
      );
    });

    test(
      'self sign-up is off: patients cannot create their own account',
      () async {
        h.user('walkin');
        final r = await h.call(
          'POST',
          '/patient-accounts',
          uid: 'walkin',
          body: {'displayName': 'Walk In'},
        );
        expect(r.statusCode, 403);
      },
    );

    test('staff without the link permission cannot give app access', () async {
      h.member('desk', tid, 'pharmacist');
      final pid = await patient();
      final r = await h.call('POST', '/patients/$pid/app-access', uid: 'desk');
      expect(r.statusCode, anyOf(403, 404));
      expect(h.authAdmin.byEmail.containsKey('asha@new.test'), isFalse);
    });

    test('another clinic cannot see or grant this record', () async {
      final pid = await patient();
      h.user('other_owner');
      await h.createClinic('other_owner', name: 'Other Clinic');
      final r = await h.call(
        'POST',
        '/patients/$pid/app-access',
        uid: 'other_owner',
      );
      expect(r.statusCode, 404);
    });
  });
}
