import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  group('backTarget', () {
    const sections = ['/appointments', '/records', '/notifications'];
    String? up(String l) => backTarget(l, home: '/', sections: sections);

    test('a detail page goes up to its section', () {
      expect(up('/appointments/ten_1/apt_1'), '/appointments');
      expect(up('/notifications/settings'), '/notifications');
    });
    test('a section, or a page without one, goes home', () {
      expect(up('/appointments'), '/');
      expect(up('/family'), '/');
    });
    test('home has nowhere to go', () => expect(up('/'), isNull));
    test('the longest section wins', () {
      expect(
        backTarget(
          '/records/invoices/c/i',
          home: '/',
          sections: ['/records', '/records/invoices'],
        ),
        '/records/invoices',
      );
    });
  });

  group('AppBackHandler', () {
    late GoRouter router;
    late int exits;
    late int guarded;
    late DateTime now;

    Widget page(String name) => Scaffold(
      body: Builder(
        builder: (context) => Column(
          children: [
            Text('page $name'),
            TextButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => const AlertDialog(content: Text('a dialog')),
              ),
              child: const Text('open dialog'),
            ),
          ],
        ),
      ),
    );

    Future<void> pump(WidgetTester t, {String initial = '/'}) async {
      exits = 0;
      now = DateTime(2026, 12, 12, 10);
      guarded = 0;
      router = GoRouter(
        initialLocation: initial,
        routes: [
          ShellRoute(
            builder: (context, state, child) => AppBackHandler(
              home: '/',
              sections: const ['/appointments'],
              exitWindow: const Duration(seconds: 2),
              onExit: () async => exits++,
              clock: () => now,
              child: child,
            ),
            routes: [
              GoRoute(path: '/', builder: (c, s) => page('home')),
              GoRoute(
                path: '/appointments',
                builder: (c, s) => page('appointments'),
              ),
              GoRoute(
                path: '/appointments/:id',
                builder: (c, s) => page('detail ${s.pathParameters['id']}'),
              ),
              GoRoute(
                path: '/draft',
                builder: (c, s) => PopScope(
                  canPop: false,
                  onPopInvokedWithResult: (didPop, _) {
                    if (!didPop) guarded++;
                  },
                  child: page('draft'),
                ),
              ),
            ],
          ),
        ],
      );
      await t.pumpWidget(
        MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: appLocalizationDelegates,
        ),
      );
      await t.pumpAndSettle();
    }

    Future<void> back(WidgetTester t) async {
      await t.binding.handlePopRoute();
      await t.pumpAndSettle();
    }

    String where() => router.routerDelegate.currentConfiguration.uri.path;

    testWidgets('returns to the page it came from', (t) async {
      await pump(t);
      unawaited(router.push('/appointments/a1'));
      await t.pumpAndSettle();
      expect(find.text('page detail a1'), findsOneWidget);
      await back(t);
      expect(where(), '/');
      expect(find.text('page home'), findsOneWidget);
      expect(exits, 0);
    });

    testWidgets(
      'opened directly (a notification): goes up to the section, then home',
      (t) async {
        await pump(t, initial: '/appointments/a1');
        await back(t);
        expect(where(), '/appointments');
        await back(t);
        expect(where(), '/');
        expect(exits, 0);
      },
    );

    testWidgets('closes a dialog before anything else', (t) async {
      await pump(t, initial: '/appointments');
      await t.tap(find.text('open dialog'));
      await t.pumpAndSettle();
      expect(find.text('a dialog'), findsOneWidget);
      await back(t);
      expect(find.text('a dialog'), findsNothing);
      expect(where(), '/appointments');
    });

    testWidgets('a page guarding unsaved work is asked, not left', (t) async {
      await pump(t);
      unawaited(router.push('/draft'));
      await t.pumpAndSettle();
      await back(t);
      expect(guarded, 1);
      expect(find.text('page draft'), findsOneWidget);
    });

    testWidgets('on home: press back twice to leave the app', (t) async {
      await pump(t);
      await back(t);
      expect(exits, 0);
      expect(find.text('Press back again to exit'), findsOneWidget);
      await back(t);
      expect(exits, 1);
    });

    testWidgets('a slow second press does not leave the app', (t) async {
      await pump(t);
      await back(t);
      now = now.add(const Duration(seconds: 3));
      await back(t);
      expect(exits, 0, reason: 'too slow: counts as a new first press');
      now = now.add(const Duration(seconds: 1));
      await back(t);
      expect(exits, 1);
    });
  });
}
