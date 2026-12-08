import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _host(Widget child, {double width = 800}) => MaterialApp(
  home: Scaffold(
    body: Center(
      child: SizedBox(width: width, child: child),
    ),
  ),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every role has a bundled male, female and emblem avatar', () async {
    final paths = [
      for (final r in EcAvatarRole.values)
        for (final g in EcAvatarGender.values) EcRoleAvatar.assetFor(r, g),
      EcRoleAvatar.assetFor(null, EcAvatarGender.female),
    ];
    expect(paths.toSet(), hasLength(EcAvatarRole.values.length * 3 + 1));
    for (final p in paths) {
      final svg = await rootBundle.loadString('packages/design_system/$p');
      expect(svg, startsWith('<svg'), reason: p);
      expect(svg, contains('viewBox="0 0 128 128"'), reason: p);
      // Plain shapes only: no fonts, scripts or external references.
      expect(svg, isNot(contains('<text')), reason: p);
      expect(svg, isNot(contains('<script')), reason: p);
      expect(svg, isNot(contains('href')), reason: p);
    }
  });

  test('wire values map to roles; only male/female pick a person', () {
    expect(EcAvatarRole.tryParse('lab_technician'), EcAvatarRole.labTechnician);
    expect(EcAvatarRole.tryParse('super_admin'), isNull);
    expect(EcAvatarGender.fromWire('female'), EcAvatarGender.female);
    expect(EcAvatarGender.fromWire('male'), EcAvatarGender.male);
    for (final g in ['other', 'undisclosed', null, 'robot']) {
      expect(EcAvatarGender.fromWire(g), EcAvatarGender.neutral, reason: g);
    }
    expect(
      EcRoleAvatar.assetFor(EcAvatarRole.doctor, EcAvatarGender.female),
      'assets/avatars/doctor_female.svg',
    );
    expect(
      EcRoleAvatar.assetFor(null, EcAvatarGender.male),
      'assets/avatars/generic.svg',
    );
    for (final r in EcAvatarRole.values) {
      expect(
        EcAvatarRole.tryParse(r.wireName),
        r,
        reason: 'wire name round-trips',
      );
    }
  });

  testWidgets('avatar renders the SVG with a descriptive label', (t) async {
    final semantics = t.ensureSemantics();
    await t.pumpWidget(
      _host(
        Center(
          child: EcRoleAvatar.fromWire(
            role: 'doctor',
            gender: 'female',
            size: 64,
          ),
        ),
      ),
    );
    expect(find.byType(SvgPicture), findsOneWidget);
    expect(find.bySemanticsLabel('Female doctor'), findsOneWidget);
    expect(t.getSize(find.byType(EcRoleAvatar)), const Size(64, 64));
    await t.pumpWidget(
      _host(EcRoleAvatar.fromWire(role: 'receptionist', gender: 'other')),
    );
    expect(find.bySemanticsLabel('Receptionist'), findsOneWidget);
    semantics.dispose();
  });

  for (final width in [340.0, 800.0]) {
    testWidgets('profile card lays out without overflow at $width px', (
      t,
    ) async {
      await t.pumpWidget(
        _host(
          const EcProfileCard(
            name: 'Dr Asha Rao',
            role: EcAvatarRole.doctor,
            gender: EcAvatarGender.female,
            subtitle: 'Cardiology · KMC 12345',
            details: [
              EcProfileDetail(Icons.mail_outline, 'asha.rao@example.com'),
              EcProfileDetail(Icons.phone_outlined, '+91 98765 43210'),
            ],
            trailing: EcStatusChip(label: 'Active'),
          ),
          width: width,
        ),
      );
      expect(t.takeException(), isNull);
      expect(find.text('Dr Asha Rao'), findsOneWidget);
      expect(find.text('Doctor'), findsOneWidget);
      expect(find.text('Active'), findsOneWidget);
      expect(find.text('asha.rao@example.com'), findsOneWidget);
    });
  }

  testWidgets('profile card shows a placeholder until a name is typed', (
    t,
  ) async {
    await t.pumpWidget(
      _host(
        const EcProfileCard(
          name: '  ',
          role: EcAvatarRole.nurse,
          roleLabel: 'Staff nurse',
          placeholderName: 'New staff member',
        ),
      ),
    );
    expect(find.text('New staff member'), findsOneWidget);
    expect(find.text('Staff nurse'), findsOneWidget);
  });

  testWidgets('role tile reports selection and taps', (t) async {
    final semantics = t.ensureSemantics();
    var taps = 0;
    await t.pumpWidget(
      _host(
        Row(
          children: [
            EcRoleChoiceTile(
              role: EcAvatarRole.accountant,
              gender: EcAvatarGender.male,
              selected: true,
              description: 'Billing and reports',
              onTap: () => taps++,
            ),
            const EcRoleChoiceTile(
              role: EcAvatarRole.nurse,
              selected: false,
              onTap: null,
            ),
          ],
        ),
      ),
    );
    await t.tap(find.text('Accountant'));
    expect(taps, 1);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(
      t.getSemantics(find.byType(EcRoleChoiceTile).first),
      matchesSemantics(
        label: 'Accountant',
        isButton: true,
        hasSelectedState: true,
        isSelected: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    semantics.dispose();
  });
}
