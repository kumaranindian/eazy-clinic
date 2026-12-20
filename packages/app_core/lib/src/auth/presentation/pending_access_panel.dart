import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../regional/l10n_context.dart';
import '../../regional/status_labels.dart';
import '../application/auth_providers.dart';
import '../domain/pending_access.dart';

/// Clinic access waiting for the signed-in user's decision (ADR 117): a
/// clinic added this e-mail, which already had an EazyClinic login, so the
/// owner of the login must accept before anything is shared or any role
/// starts. Shows nothing when there is nothing to decide.
///
/// [onChanged] runs after an accept or decline so the host can refresh the
/// session (for example `AuthController.refreshAccess`).
class PendingAccessPanel extends ConsumerStatefulWidget {
  const PendingAccessPanel({
    required this.forPatient,
    this.onChanged,
    super.key,
  });

  final bool forPatient;
  final Future<void> Function()? onChanged;

  @override
  ConsumerState<PendingAccessPanel> createState() => _PendingAccessPanelState();
}

class _PendingAccessPanelState extends ConsumerState<PendingAccessPanel> {
  List<PendingAccessInvite>? _items;
  bool _failed = false;
  String? _busyId;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _failed = false);
    try {
      final items = await ref
          .read(pendingAccessApiProvider)
          .pendingAccess(forPatient: widget.forPatient);
      if (mounted) setState(() => _items = items);
    } on Object {
      if (mounted) setState(() => _failed = true);
    }
  }

  Future<void> _answer(
    PendingAccessInvite invite, {
    required bool accept,
  }) async {
    final t = context.l10n;
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (!accept) {
      final sure = await showEcConfirmDialog(
        context,
        title: t.pendingAccessDeclineTitle,
        message: t.pendingAccessDeclineMessage(_clinic(invite)),
        confirmLabel: t.pendingAccessDecline,
        destructive: true,
      );
      if (!sure || !mounted) return;
    }
    setState(() => _busyId = invite.id);
    try {
      final api = ref.read(pendingAccessApiProvider);
      accept ? await api.acceptAccess(invite) : await api.declineAccess(invite);
      messenger?.showSnackBar(
        SnackBar(
          content: Text(
            accept
                ? t.pendingAccessAccepted(_clinic(invite))
                : t.pendingAccessDeclined,
          ),
        ),
      );
      await widget.onChanged?.call();
      if (mounted) await _load();
    } on Object {
      messenger?.showSnackBar(
        SnackBar(content: Text(t.pendingAccessActionFailed)),
      );
    } finally {
      if (mounted) setState(() => _busyId = null);
    }
  }

  String _clinic(PendingAccessInvite i) =>
      i.clinicName ?? context.l10n.pendingAccessUnnamedClinic;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final items = _items;
    if (_failed) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EcInlineMessage(
            message: t.pendingAccessLoadFailed,
            tone: EcStatusTone.warning,
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(onPressed: _load, child: Text(t.retry)),
          ),
        ],
      );
    }
    if (items == null) {
      return const Padding(
        padding: EdgeInsets.all(EcSpacing.md),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(t.pendingAccessTitle, style: EcTypography.subsectionTitle),
        const SizedBox(height: EcSpacing.xs),
        Text(
          widget.forPatient
              ? t.pendingAccessPatientHint
              : t.pendingAccessStaffHint,
          style: EcTypography.bodySecondary,
        ),
        const SizedBox(height: EcSpacing.md),
        for (final invite in items) ...[
          _InviteCard(
            invite: invite,
            clinic: _clinic(invite),
            busy: _busyId == invite.id,
            disabled: _busyId != null,
            onAccept: () => _answer(invite, accept: true),
            onDecline: () => _answer(invite, accept: false),
          ),
          const SizedBox(height: EcSpacing.sm),
        ],
      ],
    );
  }
}

class _InviteCard extends StatelessWidget {
  const _InviteCard({
    required this.invite,
    required this.clinic,
    required this.busy,
    required this.disabled,
    required this.onAccept,
    required this.onDecline,
  });

  final PendingAccessInvite invite;
  final String clinic;
  final bool busy;
  final bool disabled;
  final VoidCallback onAccept;
  final VoidCallback onDecline;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final role = invite.role;
    return EcCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(
                Icons.local_hospital_outlined,
                color: EcColors.blue,
                size: EcIconSizes.md,
              ),
              const SizedBox(width: EcSpacing.sm),
              Expanded(
                child: Text(clinic, style: EcTypography.subsectionTitle),
              ),
            ],
          ),
          const SizedBox(height: EcSpacing.xs),
          Text(
            role == null
                ? t.pendingAccessAsPatient
                : t.pendingAccessAsRole(memberRoleLabel(t, role)),
            style: EcTypography.bodySecondary,
          ),
          const SizedBox(height: EcSpacing.md),
          Wrap(
            spacing: EcSpacing.sm,
            runSpacing: EcSpacing.sm,
            alignment: WrapAlignment.end,
            children: [
              EcSecondaryButton(
                label: t.pendingAccessDecline,
                compact: true,
                onPressed: disabled ? null : onDecline,
              ),
              EcPrimaryButton(
                label: t.pendingAccessAccept,
                compact: true,
                isLoading: busy,
                onPressed: disabled ? null : onAccept,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
