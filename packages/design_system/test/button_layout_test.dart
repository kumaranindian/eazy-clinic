import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _host(Widget child) => MaterialApp(
  theme: EcTheme.light(),
  home: Scaffold(
    body: Center(child: SizedBox(width: 800, child: child)),
  ),
);

double _width(WidgetTester t, Type button) =>
    t.getSize(find.byType(button)).width;

/// Compact buttons are inline actions; full-size buttons fill their slot.
void main() {
  testWidgets('a compact button in a Wrap takes its label width', (t) async {
    await t.pumpWidget(
      _host(
        Wrap(
          children: [
            EcPrimaryButton(label: 'New plan', compact: true, onPressed: () {}),
          ],
        ),
      ),
    );
    final w = _width(t, FilledButton);
    expect(w, lessThan(300), reason: 'not stretched across the page');
    expect(w, greaterThanOrEqualTo(EcSizes.compactButtonMinWidth));
  });

  testWidgets('header actions sit side by side, not one per row', (t) async {
    await t.pumpWidget(
      _host(
        Wrap(
          spacing: EcSpacing.md,
          children: [
            EcSecondaryButton(label: 'Edit', compact: true, onPressed: () {}),
            EcSecondaryButton(
              label: 'Suspend',
              compact: true,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
    final buttons = find.byType(OutlinedButton);
    expect(
      t.getTopLeft(buttons.first).dy,
      t.getTopLeft(buttons.last).dy,
      reason: 'same row',
    );
  });

  testWidgets('a compact button still fills a tight slot', (t) async {
    await t.pumpWidget(
      _host(
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: SizedBox(
            width: 200,
            child: EcPrimaryButton(
              label: 'Save',
              compact: true,
              onPressed: () {},
            ),
          ),
        ),
      ),
    );
    expect(_width(t, FilledButton), 200);
  });

  testWidgets('a full-size button keeps filling loose space', (t) async {
    await t.pumpWidget(
      _host(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [EcPrimaryButton(label: 'Sign in', onPressed: () {})],
        ),
      ),
    );
    expect(_width(t, FilledButton), 800);
  });

  testWidgets('a compact button keeps its width while loading', (t) async {
    Widget button({required bool loading}) => _host(
      Wrap(
        children: [
          EcSecondaryButton(
            label: 'Deactivate',
            compact: true,
            isLoading: loading,
            onPressed: () {},
          ),
        ],
      ),
    );
    await t.pumpWidget(button(loading: false));
    final idle = _width(t, OutlinedButton);
    await t.pumpWidget(button(loading: true));
    expect(_width(t, OutlinedButton), idle);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.bySemanticsLabel('Deactivate'), findsOneWidget);
  });

  testWidgets('dialog actions fit on one row', (t) async {
    await t.pumpWidget(
      _host(
        AlertDialog(
          title: const Text('Book'),
          actions: [
            TextButton(onPressed: () {}, child: const Text('Cancel')),
            EcPrimaryButton(label: 'Book', compact: true, onPressed: () {}),
          ],
        ),
      ),
    );
    expect(
      t.getCenter(find.text('Cancel')).dy,
      t.getCenter(find.text('Book').last).dy,
    );
  });
}
