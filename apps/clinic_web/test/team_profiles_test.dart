import 'package:api_contracts/api_contracts.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_shell_test.dart' show buildApp;
import 'control_plane_test.dart' show open;
import 'support/fake_auth.dart';
import 'support/fake_repo.dart';

const _perms = [
  'clinic.view',
  'branches.view',
  'doctors.view',
  'doctors.create',
  'doctors.update',
  'staff.view',
  'staff.create',
  'staff.update',
  'staff.invite',
];

final _doctor = <String, Object?>{
  'doctorId': 'doc_1',
  'fullName': 'Dr Asha Rao',
  'gender': 'female',
  'designation': 'Consultant',
  'specialty': 'Cardiology',
  'registrationNumber': 'KMC 123',
  'email': 'asha@example.test',
  'phone': '9876500001',
  'status': 'active',
  'accountStatus': 'none',
  'branches': <Object?>[],
};

final _staff = <String, Object?>{
  'staffId': 'stf_1',
  'fullName': 'Ravi Kumar',
  'gender': 'male',
  'role': 'receptionist',
  'email': 'ravi@example.test',
  'designation': 'Front desk',
  'status': 'active',
  'uid': 'u_1',
  'allBranches': true,
};

/// (method, path, body) of every write.
late List<(String, String, Map<String, Object?>?)> _sent;

FakeRepo _repo() {
  _sent = [];
  return FakeRepo()
    ..on('entitlements', (a, n) => entitlementsJson())
    ..on('getMap', (a, n) {
      final path = a[0]! as String;
      if (path.startsWith('/members/current/permissions')) {
        return {
          'tenantId': 'ten_1',
          'role': 'clinic_owner',
          'allBranches': true,
          'branches': <Object?>[],
          'accessLevel': 'full',
          'writesAllowed': true,
          'permissions': _perms,
        };
      }
      if (path == '/doctors/doc_1') return _doctor;
      if (path == '/staff/stf_1') return _staff;
      return ownerAccess(path);
    })
    ..on(
      'getList',
      (a, n) => [
        {'branchId': 'br_1', 'name': 'Main', 'status': 'active'},
      ],
    )
    ..on('list', (a, n) {
      final path = a[0]! as String;
      if (path == '/doctors') return listOf([_doctor]);
      if (path == '/staff') return listOf([_staff]);
      return listOf([]);
    })
    ..on('sendMap', (a, n) {
      _sent.add((
        a[0]! as String,
        a[1]! as String,
        a[2] as Map<String, Object?>?,
      ));
      return a[1] == '/doctors' ? _doctor : {..._staff, 'staffId': 'stf_2'};
    });
}

Widget _app(FakeRepo repo) => buildApp(
  repo: repo,
  session: sessionWith(
    memberships: [
      const MembershipSummaryDto(tenantId: 'ten_1', role: 'clinic_owner'),
    ],
  ),
);

EcRoleAvatar _previewAvatar(WidgetTester t) => t.widget<EcRoleAvatar>(
  find.descendant(
    of: find.byKey(const Key('profile-preview')),
    matching: find.byType(EcRoleAvatar),
  ),
);

Finder _inPreview(Finder f) =>
    find.descendant(of: find.byKey(const Key('profile-preview')), matching: f);

Future<void> _tap(WidgetTester t, Finder f) async {
  await t.ensureVisible(f);
  await t.tap(f);
  await t.pumpAndSettle();
}

void main() {
  group('staff form', () {
    testWidgets('live profile card follows name, role and gender', (t) async {
      final repo = _repo();
      await open(t, _app(repo), '/clinic/staff/new');

      // Starts as a placeholder receptionist with the role emblem.
      expect(find.text('New staff member'), findsOneWidget);
      expect(_previewAvatar(t).role, EcAvatarRole.receptionist);
      expect(_previewAvatar(t).gender, EcAvatarGender.neutral);

      await t.enterText(
        find.widgetWithText(TextFormField, 'Full name'),
        'Meena Iyer',
      );
      await t.pump();
      expect(_inPreview(find.text('Meena Iyer')), findsOneWidget);

      await _tap(t, find.byKey(const Key('gender-female')));
      expect(_previewAvatar(t).gender, EcAvatarGender.female);

      // Every assignable role is a picture tile; picking one updates the card.
      for (final r in [
        'clinic_admin',
        'doctor',
        'receptionist',
        'nurse',
        'accountant',
        'lab_technician',
        'pharmacist',
      ]) {
        expect(find.byKey(Key('role-$r')), findsOneWidget, reason: r);
      }
      await _tap(t, find.byKey(const Key('role-nurse')));
      expect(_previewAvatar(t).role, EcAvatarRole.nurse);
      final tile = t.widget<EcRoleChoiceTile>(
        find.byKey(const Key('role-nurse')),
      );
      expect(tile.selected, isTrue);
      expect(tile.gender, EcAvatarGender.female);
    });

    testWidgets('gender and chosen role are sent to the backend', (t) async {
      final repo = _repo();
      await open(t, _app(repo), '/clinic/staff/new');
      await t.enterText(
        find.widgetWithText(TextFormField, 'Full name'),
        'Meena Iyer',
      );
      await t.enterText(
        find.widgetWithText(TextFormField, 'Email'),
        'meena@example.test',
      );
      await _tap(t, find.byKey(const Key('gender-female')));
      await _tap(t, find.byKey(const Key('role-lab_technician')));
      await _tap(t, find.widgetWithText(FilterChip, 'Main'));
      await _tap(t, find.text('Add staff').last);
      final create = _sent.firstWhere((s) => s.$2 == '/staff');
      expect(create.$3!['gender'], 'female');
      expect(create.$3!['role'], 'lab_technician');
      expect(create.$3!['branchIds'], ['br_1']);
    });

    testWidgets('no gender chosen means no gender field', (t) async {
      final repo = _repo();
      await open(t, _app(repo), '/clinic/staff/new');
      await t.enterText(find.widgetWithText(TextFormField, 'Full name'), 'Sam');
      await t.enterText(
        find.widgetWithText(TextFormField, 'Email'),
        'sam@example.test',
      );
      await _tap(t, find.widgetWithText(FilterChip, 'Main'));
      await _tap(t, find.text('Add staff').last);
      final create = _sent.firstWhere((s) => s.$2 == '/staff');
      expect(create.$3!.containsKey('gender'), isFalse);
    });
  });

  group('doctor form', () {
    testWidgets('preview shows a doctor and sends the gender', (t) async {
      final repo = _repo();
      await open(t, _app(repo), '/clinic/doctors/new');
      expect(find.text('New doctor'), findsOneWidget);
      expect(_previewAvatar(t).role, EcAvatarRole.doctor);
      await t.enterText(
        find.widgetWithText(TextFormField, 'Full name'),
        'Dr Vikram Shah',
      );
      await t.enterText(
        find.widgetWithText(TextFormField, 'Speciality'),
        'Paediatrics',
      );
      await t.pump();
      expect(_inPreview(find.text('Dr Vikram Shah')), findsOneWidget);
      expect(find.text('Paediatrics'), findsWidgets);
      await _tap(t, find.byKey(const Key('gender-male')));
      expect(_previewAvatar(t).gender, EcAvatarGender.male);
      await t.enterText(
        find.widgetWithText(TextFormField, 'Email'),
        'vikram@example.test',
      );
      await t.enterText(
        find.widgetWithText(TextFormField, 'Phone'),
        '9876500002',
      );
      await _tap(t, find.text('Add doctor').last);
      final create = _sent.firstWhere((s) => s.$2 == '/doctors');
      expect(create.$3!['gender'], 'male');
    });

    testWidgets('editing keeps the saved gender', (t) async {
      final repo = _repo();
      await open(t, _app(repo), '/clinic/doctors/doc_1/edit');
      await t.pumpAndSettle();
      expect(_previewAvatar(t).gender, EcAvatarGender.female);
      expect(
        t.widget<ChoiceChip>(find.byKey(const Key('gender-female'))).selected,
        isTrue,
      );
    });
  });

  group('profile pages and lists', () {
    testWidgets('doctor profile opens with the illustrated card', (t) async {
      await open(t, _app(_repo()), '/clinic/doctors/doc_1');
      final card = t.widget<EcProfileCard>(find.byType(EcProfileCard));
      expect(card.name, 'Dr Asha Rao');
      expect(card.role, EcAvatarRole.doctor);
      expect(card.gender, EcAvatarGender.female);
      expect(
        find.text('Consultant · Cardiology · Reg. KMC 123'),
        findsOneWidget,
      );
    });

    testWidgets('staff profile uses the person\'s role and gender', (t) async {
      await open(t, _app(_repo()), '/clinic/staff/stf_1');
      final card = t.widget<EcProfileCard>(find.byType(EcProfileCard));
      expect(card.role, EcAvatarRole.receptionist);
      expect(card.gender, EcAvatarGender.male);
      expect(find.text('All branches'), findsWidgets);
    });

    testWidgets('lists show a role avatar on every row', (t) async {
      await open(t, _app(_repo()), '/clinic/staff');
      var avatar = t.widget<EcRoleAvatar>(find.byType(EcRoleAvatar).first);
      expect(avatar.role, EcAvatarRole.receptionist);
      expect(avatar.gender, EcAvatarGender.male);
      await open(t, _app(_repo()), '/clinic/doctors');
      avatar = t.widget<EcRoleAvatar>(find.byType(EcRoleAvatar).first);
      expect(avatar.role, EcAvatarRole.doctor);
      expect(avatar.gender, EcAvatarGender.female);
    });
  });
}
