import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'push_controller.dart';
import 'push_message.dart';

/// Keeps a signed-in app current (ADR 118). Place it around the signed-in
/// screens. It
///
/// * turns push messages on for this phone ([PushController.enable]);
/// * calls [onRefresh] when a push message arrives while the app is open and
///   when the app comes back to the foreground, so a change made elsewhere
///   (for example an appointment booked at the front desk) shows without
///   restarting the app;
/// * calls [onOpen] for a notification the user tapped, including the one
///   that started the app.
///
/// Refreshing only re-reads data through the API; it never decides access.
class LiveUpdates extends ConsumerStatefulWidget {
  const LiveUpdates({
    required this.onRefresh,
    required this.onOpen,
    required this.child,
    this.resumeInterval = const Duration(seconds: 5),
    super.key,
  });

  final VoidCallback onRefresh;
  final void Function(PushMessage message) onOpen;
  final Widget child;

  /// Coming back to the app more often than this refreshes only once.
  final Duration resumeInterval;

  @override
  ConsumerState<LiveUpdates> createState() => _LiveUpdatesState();
}

class _LiveUpdatesState extends ConsumerState<LiveUpdates> {
  late final AppLifecycleListener _lifecycle;
  final _subs = <StreamSubscription<PushMessage>>[];
  DateTime? _lastResume;

  @override
  void initState() {
    super.initState();
    final c = ref.read(pushControllerProvider);
    _subs
      ..add(c.platform.onForeground.listen((_) => widget.onRefresh()))
      ..add(c.platform.onOpened.listen(_open));
    _lifecycle = AppLifecycleListener(onResume: _resumed);
    unawaited(_start(c));
  }

  Future<void> _start(PushController c) async {
    await c.enable();
    final launch = await c.platform.takeLaunchMessage();
    if (launch != null && mounted) _open(launch);
  }

  void _resumed() {
    final now = DateTime.now();
    final last = _lastResume;
    if (last != null && now.difference(last) < widget.resumeInterval) return;
    _lastResume = now;
    widget.onRefresh();
  }

  void _open(PushMessage m) {
    if (!mounted) return;
    widget.onRefresh();
    widget.onOpen(m);
  }

  @override
  void dispose() {
    for (final s in _subs) {
      unawaited(s.cancel());
    }
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
