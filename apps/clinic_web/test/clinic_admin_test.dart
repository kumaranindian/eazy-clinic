import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart';
import 'package:clinic_web/features/clinic_admin/form_kit.dart'
    show weekdayNames;
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_shell_test.dart' show buildApp, routerOf;
import 'control_plane_test.dart' show open;
import 'support/fake_auth.dart';
import 'support/fake_repo.dart';

const _ownerPerms = [
  'clinic.view',
  'clinic.update',
  'branches.view',
  'branches.create',
  'branches.update',
  'doctors.view',
  'staff.view',
  'staff.invite',
  'roles.view',
];

Map<String, Object?> _access(
  List<String> perms, {
  String role = 'clinic_owner',
}) => {
  'tenantId': 'ten_1',
  'role': role,
  'allBranches': true,
  'branches': [
    {'branchId': 'br_1', 'name': 'Main'},
    {'branchId': 'br_2', 'name': 'North'},
  ],
  'accessLevel': 'full',
  'writesAllowed': true,
  'permissions': perms,
};

FakeRepo _repo(List<String> perms, {String role = 'clinic_owner'}) {
  final r = FakeRepo();
  r.on('entitlements', (a, n) => entitlementsJson());
  r.on('getMap', (a, n) {
    final path = a[0]! as String;
    if (path.startsWith('/members/current/permissions')) {
      return _access(perms, role: role);
    }
    return ownerAccess(path);
  });
  r.on('list', (a, n) {
    final path = a[0]! as String;
    if (path == '/branches') {
      return listOf([
        {
          'branchId': 'br_1',
          'name': 'Main',
          'code': 'MAIN',
          'type': 'clinic',
          'status': 'active',
          'address': {'city': 'Pune'},
        },
      ]);
    }
    return listOf([]);
  });
  return r;
}

Widget _app(FakeRepo repo, {bool member = true}) => buildApp(
  repo: repo,
  session: sessionWith(
    memberships: member
        ? [const MembershipSummaryDto(tenantId: 'ten_1', role: 'clinic_owner')]
        : const [],
  ),
);

void main() {
  group('clinic navigation follows backend permissions', () {
    testWidgets('owner sees every section and the branch selector', (t) async {
      await open(t, _app(_repo(_ownerPerms)), '/clinic');
      for (final l in ['Branches', 'Doctors', 'Staff', 'Invitations']) {
        expect(find.text(l), findsWidgets);
      }
      expect(find.byKey(const Key('branch-selector')), findsOneWidget);
    });

    testWidgets('a limited role does not see staff or access sections', (
      t,
    ) async {
      final repo = _repo([
        'clinic.view',
        'branches.view',
      ], role: 'receptionist');
      await open(t, _app(repo), '/clinic');
      expect(find.text('Branches'), findsWidgets);
      expect(find.text('Staff'), findsNothing);
      expect(find.text('Roles & access'), findsNothing);
      expect(find.text('Invitations'), findsNothing);
    });
  });

  group('accessibility (QA retest)', () {
    testWidgets(
      'overview exposes labelled rows, not unlabelled read-only textboxes',
      (t) async {
        final handle = t.ensureSemantics();
        await open(t, _app(_repo(_ownerPerms)), '/clinic');
        // a laptop screen: the side navigation is shown
        t.view.devicePixelRatio = 1;
        t.view.physicalSize = const Size(1372, 886);
        addTearDown(t.view.reset);
        await t.pumpAndSettle();
        expect(find.semantics.byFlag(SemanticsFlag.isTextField), findsNothing);
        // rows read as "Label: value"; sidebar items are named buttons
        expect(find.semantics.byLabel(RegExp(r'^[A-Z][^:]*: ')), findsAny);
        expect(find.semantics.byLabel('Doctors'), findsOne);
        expect(find.semantics.byLabel('Branches'), findsOne);
        // the branch selector says what it is, not only its value
        expect(
          find.semantics.byLabel(RegExp('Branch.*All branches', dotAll: true)),
          findsAny,
        );
        handle.dispose();
      },
    );
  });

  group('branches', () {
    testWidgets('list shows rows and the create action for permitted roles', (
      t,
    ) async {
      await open(t, _app(_repo(_ownerPerms)), '/clinic/branches');
      expect(find.textContaining('Main (MAIN)'), findsOneWidget);
      expect(find.text('New branch'), findsOneWidget);
    });

    testWidgets('create action is hidden without branches.create', (t) async {
      final repo = _repo(['clinic.view', 'branches.view']);
      await open(t, _app(repo), '/clinic/branches');
      expect(find.textContaining('Main (MAIN)'), findsOneWidget);
      expect(find.text('New branch'), findsNothing);
    });

    testWidgets('empty list shows guidance', (t) async {
      final repo = _repo(_ownerPerms)..on('list', (a, n) => listOf([]));
      await open(t, _app(repo), '/clinic/branches');
      expect(find.text('No branches yet'), findsOneWidget);
    });

    testWidgets('form validates and sends nothing when invalid', (t) async {
      final repo = _repo(_ownerPerms);
      await open(t, _app(repo), '/clinic/branches/new');
      final create = find.text('Create branch');
      await t.ensureVisible(create);
      await t.tap(create);
      await t.pumpAndSettle();
      expect(find.textContaining('required'), findsWidgets);
      expect(repo.calls, isNot(contains('sendMap')));
    });

    testWidgets('a list failure shows an error with retry', (t) async {
      final repo = _repo(_ownerPerms)
        ..on('list', (a, n) => throw const ApiFailure(message: 'Nope'));
      await open(t, _app(repo), '/clinic/branches');
      expect(find.text('Try again'), findsOneWidget);
    });
  });

  group('invitation acceptance', () {
    testWidgets('a link without a token is explained', (t) async {
      await open(t, _app(FakeRepo(), member: false), '/accept-invitation');
      expect(find.textContaining('incomplete'), findsOneWidget);
    });

    testWidgets('accepting posts only the token', (t) async {
      final repo = FakeRepo()..on('sendMap', (a, n) => {'ok': true});
      await open(
        t,
        _app(repo, member: false),
        '/accept-invitation?token=ecinv_abc',
      );
      await t.tap(find.text('Accept invitation'));
      await t.pumpAndSettle();
      final call = repo.callArgs.firstWhere((c) => c.length == 3);
      expect(call[1], '/invitations/accept');
      expect(call[2], {'token': 'ecinv_abc'});
    });

    testWidgets('a refusal is shown without leaking detail', (t) async {
      final repo = FakeRepo()
        ..on(
          'sendMap',
          (a, n) =>
              throw const ApiFailure(message: 'This invitation is not valid.'),
        );
      await open(
        t,
        _app(repo, member: false),
        '/accept-invitation?token=ecinv_bad',
      );
      await t.tap(find.text('Accept invitation'));
      await t.pumpAndSettle();
      expect(find.text('This invitation is not valid.'), findsOneWidget);
      expect(routerOf(t), isNotNull);
    });
  });

  group('clinic settings', () {
    FakeRepo settingsRepo({
      String currency = 'AED',
      bool canEdit = true,
      List<Map<String, Object?>> holidays = const [
        {'date': '2027-01-26', 'name': 'Republic Day'},
      ],
    }) {
      final r = _repo([
        ..._ownerPerms.where((p) => canEdit || p != 'clinic.settings.manage'),
        if (canEdit) 'clinic.settings.manage',
      ]);
      final base = r.handlers['getMap']!;
      r.on('getMap', (a, n) {
        if (a[0] == '/clinics/current/settings') {
          return {
            'timezone': 'Asia/Dubai',
            'currency': currency,
            'language': 'en',
            'appointmentDurationMinutes': 15,
            'consultationDurationMinutes': 15,
            'doctorRegistrationRequired': true,
            'weeklyHours': {
              '1': {'open': true, 'from': '09:00', 'to': '17:00'},
              '7': {'open': false},
            },
            'holidays': holidays,
            'specialDays': <Object?>[],
          };
        }
        return base(a, n);
      });
      r.on('sendMap', (a, n) => <String, Object?>{});
      return r;
    }

    Future<void> openSettings(WidgetTester t, FakeRepo repo) async {
      t.view.devicePixelRatio = 1;
      t.view.physicalSize = const Size(1400, 2400);
      addTearDown(t.view.reset);
      await open(t, _app(repo), '/clinic/settings');
    }

    Future<Map<String, Object?>> save(WidgetTester t, FakeRepo repo) async {
      await t.ensureVisible(find.text('Save settings'));
      await t.tap(find.text('Save settings'));
      await t.pumpAndSettle();
      final i = repo.calls.lastIndexOf('sendMap');
      expect(i, isNot(-1), reason: 'settings were saved');
      return repo.callArgs[i][2]! as Map<String, Object?>;
    }

    testWidgets('shows the country currency and never sends one', (t) async {
      final repo = settingsRepo();
      await openSettings(t, repo);
      expect(find.textContaining('AED'), findsOneWidget);
      expect(find.text("Set by the clinic's country."), findsOneWidget);
      final body = await save(t, repo);
      expect(body.containsKey('currency'), isFalse);
    });

    testWidgets('holidays show a readable date and an editable name', (
      t,
    ) async {
      final repo = settingsRepo();
      await openSettings(t, repo);
      expect(find.text('Tue, 26 Jan 2027'), findsOneWidget);
      expect(find.text('2027-01-26'), findsNothing);
      await t.enterText(
        find.widgetWithText(TextFormField, 'Holiday name'),
        'Republic Day (India)',
      );
      final body = await save(t, repo);
      expect(body['holidays'], [
        {'date': '2027-01-26', 'name': 'Republic Day (India)'},
      ]);
    });

    testWidgets('closed days line up with open days', (t) async {
      await openSettings(t, settingsRepo());
      final monday = t.getTopLeft(find.text(weekdayNames[0]));
      final sunday = t.getTopLeft(find.text(weekdayNames[6]));
      expect(find.text('Closed'), findsWidgets);
      expect(sunday.dx, monday.dx);
    });

    testWidgets('BUG-9: long day names stay on one line', (t) async {
      await openSettings(t, settingsRepo());
      final oneLine = t.getSize(find.text(weekdayNames[0])).height;
      for (final day in weekdayNames) {
        expect(t.getSize(find.text(day)).height, oneLine, reason: day);
      }
    });

    testWidgets('BUG-7: holidays read "date · name", sorted by date', (
      t,
    ) async {
      final repo = settingsRepo(
        canEdit: false,
        holidays: [
          {'date': '2027-08-15', 'name': 'Independence Day'},
          {'date': '2027-01-26', 'name': 'Republic Day'},
          {'date': '2027-03-01', 'name': ''},
        ],
      );
      await openSettings(t, repo);
      final republic = find.text('Tue, 26 Jan 2027 · Republic Day');
      final unnamed = find.text('Mon, 1 Mar 2027');
      final independence = find.text('Sun, 15 Aug 2027 · Independence Day');
      for (final f in [republic, unnamed, independence]) {
        expect(f, findsOneWidget);
      }
      expect(t.getTopLeft(republic).dy, lessThan(t.getTopLeft(unnamed).dy));
      expect(t.getTopLeft(unnamed).dy, lessThan(t.getTopLeft(independence).dy));
      expect(find.text('2027-01-26'), findsNothing);
    });
  });
}
