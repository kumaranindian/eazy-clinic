import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../regional/l10n_context.dart';

/// Where the Android back button / back gesture leads when there is no
/// earlier page to return to (the screen was opened from a notification, a
/// bottom-bar tab, or after the app started): the section the page belongs to
/// (`/appointments/c1/a1` → `/appointments`), then [home]. Null on [home].
String? backTarget(
  String location, {
  required String home,
  required Iterable<String> sections,
}) {
  if (location == home) return null;
  String? best;
  for (final s in sections) {
    if (s == home || !location.startsWith('$s/')) continue;
    if (best == null || s.length > best.length) best = s;
  }
  return best ?? home;
}

/// Back button and back gesture for the signed-in screens of the patient and
/// doctor apps, in the order people expect from an Android app:
///
/// 1. Close what is open on top (dialog, menu, sheet, drawer) or return to the
///    previous page. A page that guards unsaved work (`PopScope`) still asks
///    first.
/// 2. Otherwise go up: from a detail page to its section, from a section to
///    [home].
/// 3. On [home], the first press says "Press back again to exit"; a second
///    press within [exitWindow] leaves the app.
///
/// Never leaves the app silently from an inner screen.
class AppBackHandler extends StatefulWidget {
  const AppBackHandler({
    required this.home,
    required this.sections,
    required this.child,
    this.exitWindow = const Duration(seconds: 2),
    this.onExit,
    this.clock = DateTime.now,
    super.key,
  });

  final String home;

  /// Section roots (bottom-bar tabs and other list pages), e.g.
  /// `/appointments`, `/records`, `/notifications`.
  final List<String> sections;
  final Widget child;
  final Duration exitWindow;

  /// Leaves the app (tests replace it). Defaults to [SystemNavigator.pop].
  final Future<void> Function()? onExit;

  /// Time source for the double press (tests replace it).
  final DateTime Function() clock;

  @override
  State<AppBackHandler> createState() => _AppBackHandlerState();
}

class _AppBackHandlerState extends State<AppBackHandler> {
  DateTime? _lastAtHome;

  Future<bool> _onBack() async {
    final router = GoRouter.of(context);
    // dialogs, sheets, drawers, pushed pages and unsaved-work guards first
    if (await router.routerDelegate.popRoute()) return true;
    if (!mounted) return true;
    final location = router.routerDelegate.currentConfiguration.uri.path;
    final target = backTarget(
      location,
      home: widget.home,
      sections: widget.sections,
    );
    if (target != null) {
      _lastAtHome = null;
      router.go(target);
      return true;
    }
    final now = widget.clock();
    final last = _lastAtHome;
    if (last != null && now.difference(last) <= widget.exitWindow) {
      _lastAtHome = null;
      await (widget.onExit ?? SystemNavigator.pop)();
      return true;
    }
    _lastAtHome = now;
    ScaffoldMessenger.maybeOf(context)
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(context.l10n.backAgainToExit),
          duration: widget.exitWindow,
        ),
      );
    return true;
  }

  @override
  Widget build(BuildContext context) =>
      BackButtonListener(onBackButtonPressed: _onBack, child: widget.child);
}

/// Opening pages so that back returns to where the person was.
extension AppNavigation on BuildContext {
  /// Opens [location] on top of the current page (back returns here). On the
  /// web the address bar must show every page, so it navigates instead and
  /// the browser keeps the history.
  void openPage(String location) {
    if (kIsWeb) {
      go(location);
    } else {
      unawaited(push<Object?>(location));
    }
  }

  /// Shows [location] in place of the current page (a new version of the
  /// same record): back still returns to the page before it.
  void replacePage(String location) {
    if (!kIsWeb && canPop()) {
      pushReplacement(location);
    } else {
      go(location);
    }
  }

  /// Leaves the current page: back to the previous one, or to [fallback]
  /// when it was opened directly.
  void leavePage(String fallback) {
    if (canPop()) {
      pop();
    } else {
      go(fallback);
    }
  }
}
