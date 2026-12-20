import 'package:app_core/app_core.dart';
import 'package:app_push/app_push.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../push/push_service.dart';
import 'providers.dart';
import 'ui_kit.dart';

/// Navigation frame of the patient app (Home, Appointments, Records, Clinics,
/// Profile). It only decides what to show; the backend authorizes every call.
class PatientShell extends ConsumerWidget {
  const PatientShell({required this.location, required this.child, super.key});

  final String location;
  final Widget child;

  static const _items = <(String, EcNavDestination)>[
    ('/', EcNavDestination(label: 'Home', icon: Icons.home_outlined)),
    (
      '/appointments',
      EcNavDestination(label: 'Appointments', icon: Icons.event_outlined),
    ),
    (
      '/records',
      EcNavDestination(label: 'Records', icon: Icons.folder_shared_outlined),
    ),
    (
      '/clinics',
      EcNavDestination(label: 'Clinics', icon: Icons.local_hospital_outlined),
    ),
    (
      '/profile',
      EcNavDestination(label: 'Profile', icon: Icons.person_outline),
    ),
  ];

  /// Navigation label in the user's language (path decides the wording).
  static EcNavDestination _localized(
    BuildContext context,
    (String, EcNavDestination) item,
  ) {
    final t = context.l10n;
    final label = switch (item.$1) {
      '/' => t.navHome,
      '/appointments' => t.navAppointments,
      '/records' => t.navRecords,
      '/clinics' => t.navClinics,
      '/profile' => t.navProfile,
      _ => item.$2.label,
    };
    return EcNavDestination(
      label: label,
      icon: item.$2.icon,
      selectedIcon: item.$2.selectedIcon,
    );
  }

  int get _selected {
    for (var i = _items.length - 1; i > 0; i--) {
      if (location.startsWith(_items[i].$1)) return i;
    }
    return 0;
  }

  /// Where back goes up to when there is no earlier page (ADR 120).
  static const backSections = [
    '/appointments',
    '/records',
    '/clinics',
    '/profile',
    '/family',
    '/notifications',
    '/account',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) => AppBackHandler(
    home: '/',
    sections: backSections,
    child: EcNavScaffold(
      destinations: [for (final i in _items) _localized(context, i)],
      selectedIndex: _selected,
      onSelected: (i) => context.go(_items[i].$1),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: _AccountGate(child: child),
          ),
        ),
      ),
    ),
  );
}

/// Shows the screens once the person has a patient account. Patient accounts
/// are created by a clinic (ADR 117): without one, the person sees how to get
/// access and any clinic connection waiting for their answer.
class _AccountGate extends ConsumerWidget {
  const _AccountGate({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/patient/profile');
    return ref
        .watch(mapProvider(q))
        .when(
          loading: () => const EcLoadingIndicator(),
          error: (e, _) {
            if (e is ApiFailure && e.code?.httpStatus == 403) {
              return PatientNoAccessPage(
                onChanged: () async => ref.invalidate(mapProvider),
              );
            }
            return EcErrorState(
              title: 'Could not load your account',
              message: e is ApiFailure ? e.displayMessage : 'Please try again.',
              onRetry: () => ref.invalidate(mapProvider(q)),
            );
          },
          data: (_) => LiveUpdates(
            // a push message, or coming back to the app: re-read what is on
            // screen, so changes made by the clinic show at once
            onRefresh: () => refreshAll(ref),
            onOpen: (m) => GoRouter.of(context).go(
              notificationRoute(
                resourceType: m.resourceType,
                resourceId: m.resourceId,
                clinicId: m.clinicId,
              ),
            ),
            child: RefreshIndicator(
              onRefresh: () async {
                refreshAll(ref);
                await ref.read(mapProvider(q).future);
              },
              child: child,
            ),
          ),
        );
  }
}

/// Signed in, but no clinic has given this login patient access yet.
class PatientNoAccessPage extends ConsumerWidget {
  const PatientNoAccessPage({required this.onChanged, super.key});

  /// Runs after a clinic connection is accepted or declined.
  final Future<void> Function() onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: t.patientNoAccessTitle,
          subtitle: t.patientNoAccessMessage,
        ),
        PendingAccessPanel(forPatient: true, onChanged: onChanged),
        const SizedBox(height: EcSpacing.xl),
        sized(
          EcSecondaryButton(
            label: t.signOut,
            icon: Icons.logout,
            onPressed: () =>
                ref.read(authControllerProvider.notifier).signOut(),
          ),
          240,
        ),
      ],
    );
  }
}
