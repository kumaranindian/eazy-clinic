import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _app(Widget child, {double width = 1200}) => MaterialApp(
  theme: EcTheme.light(),
  home: Scaffold(
    body: Center(
      child: SizedBox(width: width, child: child),
    ),
  ),
);

final _columns = [
  EcTableColumn<Map<String, String>>(
    label: 'Name',
    flex: 2,
    cell: (r) => EcTableText(r['name']!, secondary: r['id']),
  ),
  EcTableColumn<Map<String, String>>(
    label: 'Amount',
    numeric: true,
    cell: (r) => EcTableText(r['amount']!),
  ),
];

const _rows = [
  {'name': 'Starter', 'id': 'plan_1', 'amount': '₹999.00'},
  {'name': 'Pro', 'id': 'plan_2', 'amount': '₹1,999.00'},
];

void main() {
  group('EcDataTable', () {
    testWidgets('renders headers, cells and opens a row on tap', (t) async {
      Map<String, String>? opened;
      await t.pumpWidget(
        _app(
          EcDataTable<Map<String, String>>(
            columns: _columns,
            rows: _rows,
            onRowTap: (r) => opened = r,
            minWidth: 400,
          ),
        ),
      );
      expect(find.text('NAME'), findsOneWidget);
      expect(find.text('AMOUNT'), findsOneWidget);
      expect(find.text('plan_2'), findsOneWidget);
      await t.tap(find.text('Pro'));
      expect(opened?['id'], 'plan_2');
    });

    testWidgets('scrolls sideways instead of squeezing on narrow screens', (
      t,
    ) async {
      await t.pumpWidget(
        _app(
          EcDataTable<Map<String, String>>(
            columns: _columns,
            rows: _rows,
            minWidth: 900,
          ),
          width: 360,
        ),
      );
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is SingleChildScrollView &&
              w.scrollDirection == Axis.horizontal,
        ),
        findsOneWidget,
      );
      expect(t.takeException(), isNull, reason: 'no overflow');
    });

    testWidgets('header cells are announced as headers', (t) async {
      final handle = t.ensureSemantics();
      await t.pumpWidget(
        _app(EcDataTable<Map<String, String>>(columns: _columns, rows: _rows)),
      );
      expect(
        t.getSemantics(find.text('NAME')),
        matchesSemantics(label: 'NAME', isHeader: true),
      );
      handle.dispose();
    });
  });

  group('EcDateRangeFilter', () {
    final today = DateTime(2026, 12, 7);

    test('presets are whole days ending today', () {
      final p = {
        for (final x in EcDateRangeFilter.presets(today)) x.label: x.range,
      };
      expect(p['Today'], DateTimeRange(start: today, end: today));
      expect(p['Last 7 days']!.start, DateTime(2026, 12, 1));
      expect(p['Last 7 days']!.end, today);
      expect(p['This month']!.start, DateTime(2026, 12));
      expect(p['Last month']!.start, DateTime(2026, 11));
      expect(p['Last month']!.end, DateTime(2026, 11, 30));
    });

    test('last month across a year boundary', () {
      final p = {
        for (final x in EcDateRangeFilter.presets(DateTime(2027, 1, 15)))
          x.label: x.range,
      };
      expect(p['Last month']!.start, DateTime(2026, 12));
      expect(p['Last month']!.end, DateTime(2026, 12, 31));
    });

    testWidgets('shows the preset name, picks a preset and clears', (t) async {
      DateTimeRange? value;
      await t.pumpWidget(
        StatefulBuilder(
          builder: (context, setState) => _app(
            EcDateRangeFilter(
              value: value,
              now: today,
              onChanged: (r) => setState(() => value = r),
            ),
            width: 300,
          ),
        ),
      );
      expect(find.text('Any time'), findsOneWidget);
      await t.tap(find.byType(EcDateRangeFilter));
      await t.pumpAndSettle();
      await t.tap(find.text('Last 30 days'));
      await t.pumpAndSettle();
      expect(value?.start, DateTime(2026, 11, 8));
      expect(find.text('Last 30 days'), findsOneWidget, reason: 'its name');
      await t.tap(find.byTooltip('Clear dates'));
      await t.pumpAndSettle();
      expect(value, isNull);
      expect(find.text('Any time'), findsOneWidget);
    });

    testWidgets('a custom range shows its dates', (t) async {
      await t.pumpWidget(
        _app(
          EcDateRangeFilter(
            value: DateTimeRange(
              start: DateTime(2026, 10, 3),
              end: DateTime(2026, 10, 9),
            ),
            now: today,
            onChanged: (_) {},
          ),
          width: 300,
        ),
      );
      expect(find.text('Oct 3 – Oct 9, 2026'), findsOneWidget);
    });
  });
}
