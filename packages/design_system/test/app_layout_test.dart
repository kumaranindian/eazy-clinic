import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _sections = [
  EcNavSection(
    items: [EcNavItem(id: '/', label: 'Overview', icon: Icons.home)],
  ),
  EcNavSection(
    title: 'Front desk',
    items: [
      EcNavItem(id: '/patients', label: 'Patients', icon: Icons.groups),
      EcNavItem(id: '/queue', label: 'Queue', icon: Icons.list),
    ],
  ),
];

Widget _layout({
  required String selected,
  required ValueChanged<String> onSelected,
  Widget body = const Text('page body'),
}) => MaterialApp(
  theme: EcTheme.light(),
  home: EcAppLayout(
    sections: _sections,
    selectedId: selected,
    onSelected: onSelected,
    brand: const Text('Brand'),
    brandCollapsed: const Text('B'),
    title: EcBreadcrumb([('Front desk', null), (selected, null)]),
    actions: const [Icon(Icons.person)],
    footer: const EcAppFooter(start: '© Footer'),
    body: body,
  ),
);

void _size(WidgetTester t, Size s) {
  t.view.physicalSize = s;
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
}

void main() {
  group('EcAppLayout', () {
    testWidgets('desktop: grouped panel, header, footer and the page', (
      t,
    ) async {
      _size(t, const Size(1400, 900));
      String? picked;
      await t.pumpWidget(
        _layout(selected: '/patients', onSelected: (id) => picked = id),
      );
      expect(find.text('FRONT DESK'), findsOneWidget);
      expect(find.text('Brand'), findsOneWidget);
      expect(find.text('© Footer'), findsOneWidget);
      expect(find.text('page body'), findsOneWidget);
      final patients = t.widget<Semantics>(
        find
            .byWidgetPredicate(
              (w) => w is Semantics && w.properties.label == 'Patients',
            )
            .first,
      );
      expect(patients.properties.selected, isTrue);
      await t.tap(find.text('Queue'));
      expect(picked, '/queue');
    });

    testWidgets('the panel collapses to icons with tooltips', (t) async {
      _size(t, const Size(1400, 900));
      await t.pumpWidget(_layout(selected: '/', onSelected: (_) {}));
      await t.tap(find.byKey(const Key('nav-collapse')));
      await t.pumpAndSettle();
      expect(find.text('Queue'), findsNothing);
      expect(find.text('FRONT DESK'), findsNothing);
      expect(find.text('B'), findsOneWidget);
      expect(find.byTooltip('Queue'), findsOneWidget);
      expect(find.byTooltip('Expand navigation'), findsOneWidget);
    });

    testWidgets('tablets start collapsed', (t) async {
      _size(t, const Size(900, 800));
      await t.pumpWidget(_layout(selected: '/', onSelected: (_) {}));
      expect(find.text('Queue'), findsNothing);
      expect(find.byTooltip('Queue'), findsOneWidget);
    });

    testWidgets('phones: a drawer, no footer, only the current page named', (
      t,
    ) async {
      _size(t, const Size(380, 800));
      String? picked;
      await t.pumpWidget(
        _layout(selected: '/patients', onSelected: (id) => picked = id),
      );
      expect(find.text('© Footer'), findsNothing);
      expect(find.text('FRONT DESK'), findsNothing);
      await t.tap(find.byTooltip('Open navigation menu'));
      await t.pumpAndSettle();
      await t.tap(find.text('Queue'));
      await t.pumpAndSettle();
      expect(picked, '/queue');
      expect(find.byType(Drawer), findsNothing, reason: 'closed after a pick');
    });
  });

  group('EcPagination', () {
    Widget pager({
      required int page,
      required int shown,
      required bool hasNext,
      int? total,
      ValueChanged<int>? onPage,
    }) => MaterialApp(
      theme: EcTheme.light(),
      home: Scaffold(
        body: EcPagination(
          page: page,
          pageSize: 20,
          shown: shown,
          hasNext: hasNext,
          total: total,
          noun: 'patients',
          onPage: onPage ?? (_) {},
        ),
      ),
    );

    testWidgets('range, page count and navigation', (t) async {
      final pages = <int>[];
      await t.pumpWidget(
        pager(page: 2, shown: 20, hasNext: true, total: 45, onPage: pages.add),
      );
      expect(find.text('Showing 21–40 of 45 patients'), findsOneWidget);
      expect(find.text('Page 2 of 3'), findsOneWidget);
      await t.tap(find.byTooltip('Next page'));
      await t.tap(find.byTooltip('Previous page'));
      await t.tap(find.byTooltip('First page'));
      expect(pages, [3, 1, 1]);
    });

    testWidgets('first page and unknown total', (t) async {
      await t.pumpWidget(pager(page: 1, shown: 20, hasNext: true));
      expect(find.text('Showing 1–20 patients'), findsOneWidget);
      expect(find.text('Page 1'), findsOneWidget);
      final prev = t.widget<IconButton>(
        find.byKey(const Key('pagination-previous')),
      );
      expect(prev.onPressed, isNull);
    });

    testWidgets('last page cannot go further', (t) async {
      await t.pumpWidget(pager(page: 3, shown: 5, hasNext: false, total: 45));
      expect(find.text('Showing 41–45 of 45 patients'), findsOneWidget);
      final next = t.widget<IconButton>(
        find.byKey(const Key('pagination-next')),
      );
      expect(next.onPressed, isNull);
    });
  });
}
