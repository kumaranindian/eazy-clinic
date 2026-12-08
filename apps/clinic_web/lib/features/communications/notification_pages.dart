import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../finance/finance_kit.dart';
import '../patients/dialogs.dart';
import '../scheduling/scheduling_providers.dart';
import '../shared/async_body.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';

void _refresh(WidgetRef ref) {
  ref
    ..invalidate(mapProvider)
    ..invalidate(listProvider);
}

/// Where a notification leads. The link is only a convenience: the target
/// screen and the API check access again.
String? notificationRoute(Map<String, Object?> n) {
  final id = n['resourceId'];
  return switch (n['resourceType']) {
    'appointment' => '/clinic/appointments',
    'lab_report' || 'lab_order' when id != null => '/clinic/laboratory/orders',
    _ => null,
  };
}

/// Delivery channel name in the user's language.
String notificationChannelLabel(AppLocalizations t, Object? channel) =>
    switch (channel) {
      'in_app' => t.notifChannelInApp,
      'push' => t.notifChannelPush,
      'email' => t.notifChannelEmail,
      'sms' => t.notifChannelSms,
      'whatsapp' => t.notifChannelWhatsapp,
      _ => Fmt.humanize(channel),
    };

/// Notification event (category) name in the user's language.
String notificationEventLabel(AppLocalizations t, Object? event) =>
    switch (event) {
      'appointment_booked' => t.notifEventAppointmentBooked,
      'appointment_confirmed' => t.notifEventAppointmentConfirmed,
      'appointment_rescheduled' => t.notifEventAppointmentRescheduled,
      'appointment_cancelled' => t.notifEventAppointmentCancelled,
      'appointment_reminder' => t.notifEventAppointmentReminder,
      'token_generated' => t.notifEventTokenGenerated,
      'doctor_calling' => t.notifEventDoctorCalling,
      'queue_changed' => t.notifEventQueueChanged,
      'summary_available' => t.notifEventSummaryAvailable,
      'prescription_available' => t.notifEventPrescriptionAvailable,
      'report_available' => t.notifEventReportAvailable,
      'followup_reminder' => t.notifEventFollowupReminder,
      'invoice_generated' => t.notifEventInvoiceGenerated,
      'payment_received' => t.notifEventPaymentReceived,
      'refund_status' => t.notifEventRefundStatus,
      'lab_sample_rejected' => t.notifEventLabSampleRejected,
      'security_event' => t.notifEventSecurityEvent,
      'compliance_expiry' => t.notifEventComplianceExpiry,
      'clinic_announcement' => t.notifEventClinicAnnouncement,
      _ => Fmt.humanize(event),
    };

// ------------------------------------------------------------ notification center

class NotificationCenterPage extends ConsumerWidget {
  const NotificationCenterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/notifications', const {'limit': '50'});
    final cq = Query('/notifications/unread-count');
    final repo = ref.read(controlPlaneRepositoryProvider);
    final t = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: t.navNotifications,
          subtitle: t.notifSubtitle,
          actions: [
            sized(
              EcSecondaryButton(
                key: const Key('mark-all-read'),
                label: t.notifMarkAllRead,
                onPressed: () => runAction(
                  context,
                  action: () async =>
                      repo.sendMap('POST', '/notifications/read-all', {}),
                  success: t.notifAllMarkedRead,
                  after: () => _refresh(ref),
                ),
              ),
            ),
            TextButton(
              onPressed: () => context.go('/clinic/notifications/settings'),
              child: Text(t.notifPreferences),
            ),
          ],
        ),
        AsyncBody(
          value: ref.watch(mapProvider(cq)),
          onRetry: () => ref.invalidate(mapProvider(cq)),
          builder: (c) => Padding(
            padding: const EdgeInsets.only(bottom: EcSpacing.md),
            child: Text(
              key: const Key('unread-count'),
              c['capped'] == true
                  ? t.notifUnreadCapped(_count(c['unread']))
                  : t.notifUnread(_count(c['unread'])),
              style: EcTypography.bodyStrong,
            ),
          ),
        ),
        AsyncBody(
          value: ref.watch(listProvider(q)),
          onRetry: () => ref.invalidate(listProvider(q)),
          builder: (items) {
            if (items.isEmpty) {
              return EcEmptyState(
                title: t.notifEmptyTitle,
                message: t.notifEmptyMessage,
                icon: Icons.notifications_none,
              );
            }
            return Column(
              children: [
                for (final n in items)
                  EcCard(
                    key: Key('notification-${n['notificationId']}'),
                    onTap: () async {
                      final route = notificationRoute(n);
                      if (n['read'] != true) {
                        await repo.sendMap(
                          'POST',
                          '/notifications/${n['notificationId']}/read',
                          {},
                        );
                        _refresh(ref);
                      }
                      if (route != null && context.mounted) context.go(route);
                    },
                    child: Row(
                      children: [
                        Icon(
                          n['read'] == true
                              ? Icons.notifications_none
                              : Icons.notifications_active,
                          color: n['read'] == true
                              ? EcColors.textSecondary
                              : EcColors.blue,
                        ),
                        const SizedBox(width: EcSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${n['title']}',
                                style: n['read'] == true
                                    ? EcTypography.body
                                    : EcTypography.bodyStrong,
                              ),
                              Text(
                                '${n['body'] ?? ''}',
                                style: EcTypography.bodySecondary,
                              ),
                              Text(
                                Fmt.dateTime(n['createdAt']),
                                style: EcTypography.bodySecondary,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          key: Key('archive-${n['notificationId']}'),
                          tooltip: t.notifDismiss,
                          icon: const Icon(Icons.close),
                          onPressed: () => runAction(
                            context,
                            action: () async => repo.sendMap(
                              'POST',
                              '/notifications/${n['notificationId']}/archive',
                              {},
                            ),
                            success: t.notifDismissed,
                            after: () => _refresh(ref),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

// ------------------------------------------------------------------ preferences

class NotificationPreferencesPage extends ConsumerWidget {
  const NotificationPreferencesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/notifications/preferences');
    final repo = ref.read(controlPlaneRepositoryProvider);
    final t = context.l10n;
    Future<void> save(Map<String, Object?> body) => runAction(
      context,
      action: () async =>
          repo.sendMap('PATCH', '/notifications/preferences', body),
      success: t.notifPrefsSaved,
      after: () => ref.invalidate(mapProvider(q)),
    );
    return AsyncBody(
      value: ref.watch(mapProvider(q)),
      onRetry: () => ref.invalidate(mapProvider(q)),
      builder: (p) {
        final cats = ((p['categories'] as Map?) ?? const {})
            .cast<String, Object?>();
        final chans = ((p['channels'] as Map?) ?? const {})
            .cast<String, Object?>();
        final essential = ((p['essentialCategories'] as List?) ?? const [])
            .cast<String>();
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: t.notifPrefsTitle,
              subtitle: t.notifPrefsSubtitle,
            ),
            Section(
              title: t.notifChannels,
              child: Column(
                children: [
                  SwitchListTile(
                    key: const Key('pref-push'),
                    title: Text(t.notifPush),
                    value: p['pushEnabled'] != false,
                    onChanged: (v) => save({'pushEnabled': v}),
                  ),
                  for (final c in chans.entries)
                    SwitchListTile(
                      key: Key('pref-${c.key}'),
                      title: Text(notificationChannelLabel(t, c.key)),
                      subtitle: Text(t.notifChannelSetupNote),
                      value: c.value != false,
                      onChanged: (v) => save({
                        'channels': {c.key: v},
                      }),
                    ),
                ],
              ),
            ),
            Section(
              title: t.notifMessages,
              child: Column(
                children: [
                  for (final c in cats.entries)
                    SwitchListTile(
                      key: Key('pref-cat-${c.key}'),
                      title: Text(notificationEventLabel(t, c.key)),
                      subtitle: Text(
                        essential.contains(c.key)
                            ? t.notifEssentialNote
                            : t.notifOptionalNote,
                      ),
                      value: c.value == true,
                      onChanged: (v) => save({
                        'categories': {c.key: v},
                      }),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

// -------------------------------------------------------------------- administration

class NotificationAdminPage extends ConsumerStatefulWidget {
  const NotificationAdminPage({super.key});

  @override
  ConsumerState<NotificationAdminPage> createState() => _AdminState();
}

class _AdminState extends ConsumerState<NotificationAdminPage> {
  String _tab = 'deliveries';

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return Padding(
      padding: const EdgeInsets.all(EcSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeader(title: t.notifAdminTitle, subtitle: t.notifAdminSubtitle),
          Wrap(
            spacing: EcSpacing.sm,
            children: [
              for (final (k, l) in [
                ('deliveries', t.notifDeliveries),
                ('templates', t.notifTemplates),
                ('channels', t.notifChannels),
              ])
                ChoiceChip(
                  key: Key('admin-tab-$k'),
                  label: Text(l),
                  selected: _tab == k,
                  onSelected: (_) => setState(() => _tab = k),
                ),
            ],
          ),
          const SizedBox(height: EcSpacing.md),
          Expanded(
            child: switch (_tab) {
              'templates' => const SingleChildScrollView(child: _Templates()),
              'channels' => const SingleChildScrollView(child: _Channels()),
              _ => const _Deliveries(),
            },
          ),
        ],
      ),
    );
  }
}

class _Deliveries extends ConsumerWidget {
  const _Deliveries();

  static const _statuses = [
    'queued',
    'processing',
    'sent',
    'delivered',
    'retry_scheduled',
    'cancelled',
    'permanently_failed',
    'configuration_required',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hq = Query('/admin/notification-health');
    final repo = ref.read(controlPlaneRepositoryProvider);
    final t = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AsyncBody(
          value: ref.watch(mapProvider(hq)),
          onRetry: () => ref.invalidate(mapProvider(hq)),
          builder: (h) => Wrap(
            spacing: EcSpacing.md,
            runSpacing: EcSpacing.md,
            children: [
              for (final (k, l) in [
                ('failed', t.notifHealthFailed),
                ('retryBacklog', t.notifHealthRetryBacklog),
                ('configurationRequired', t.notifHealthConfigRequired),
                ('eventsWaiting', t.notifHealthEventsWaiting),
              ])
                SizedBox(
                  width: 200,
                  child: EcCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          h[k] is num
                              ? RegionalDisplay.number(h[k]! as num)
                              : '${h[k] ?? 0}',
                          key: Key('health-$k'),
                          style: EcTypography.sectionTitle,
                        ),
                        Text(l, style: EcTypography.bodySecondary),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: EcSpacing.sm),
        Text(t.notifSentMeaning, style: EcTypography.bodySecondary),
        Expanded(
          child: ListScreen(
            title: t.notifDeliveries,
            path: '/admin/notification-deliveries',
            statusOptions: _statuses,
            searchHint: t.notifFilterByStatus,
            emptyTitle: t.notifDeliveriesEmptyTitle,
            emptyMessage: t.notifDeliveriesEmptyMessage,
            rowBuilder: (context, d) {
              final failed =
                  d['status'] == 'permanently_failed' ||
                  d['status'] == 'configuration_required';
              return EcCard(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${notificationEventLabel(t, d['type'])} · ${notificationChannelLabel(t, d['channel'])}',
                            style: EcTypography.bodyStrong,
                          ),
                          Text(
                            '${t.notifDeliveryMeta(Fmt.dateTime(d['createdAt']), _count(d['attempts']))}'
                            '${d['error'] == null ? '' : ' · ${d['error']}'}',
                            style: EcTypography.bodySecondary,
                          ),
                        ],
                      ),
                    ),
                    statusChip(d['status']),
                    if (failed)
                      TextButton(
                        key: Key('retry-${d['deliveryId']}'),
                        onPressed: () async {
                          final ok = await showDialog<bool>(
                            context: context,
                            builder: (dctx) => AlertDialog(
                              title: Text(t.notifRetryTitle),
                              content: Text(t.notifRetryMessage),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.of(dctx).pop(false),
                                  child: Text(t.cancel),
                                ),
                                FilledButton(
                                  key: const Key('confirm-retry'),
                                  onPressed: () => Navigator.of(dctx).pop(true),
                                  child: Text(t.notifRetry),
                                ),
                              ],
                            ),
                          );
                          if (ok != true || !context.mounted) return;
                          await runAction(
                            context,
                            action: () async => repo.sendMap(
                              'POST',
                              '/admin/notification-deliveries/${d['deliveryId']}/retry',
                              {},
                            ),
                            success: t.notifRetryStarted,
                            after: () => _refresh(ref),
                          );
                        },
                        child: Text(t.notifRetry),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Templates extends ConsumerWidget {
  const _Templates();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/admin/notification-templates');
    final repo = ref.read(controlPlaneRepositoryProvider);
    final l = context.l10n;
    return AsyncBody(
      value: ref.watch(listProvider(q)),
      onRetry: () => ref.invalidate(listProvider(q)),
      builder: (items) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sized(
            EcPrimaryButton(
              key: const Key('new-template'),
              label: l.notifNewTemplate,
              onPressed: () async {
                final v = await showRecordDialog(
                  context,
                  title: l.notifNewTemplate,
                  note: l.notifTemplateNote(
                    context.ltr('{{clinicName}}'),
                    context.ltr('{{doctorName}}'),
                    context.ltr('{{date}}'),
                    context.ltr('{{time}}'),
                  ),
                  fields: [
                    FieldSpec('name', l.fieldName, required: true),
                    FieldSpec('eventType', l.notifEvent, required: true),
                    FieldSpec(
                      'channel',
                      l.notifChannel,
                      kind: FieldKind.choice,
                      required: true,
                      options: const [
                        'in_app',
                        'push',
                        'email',
                        'sms',
                        'whatsapp',
                      ],
                      optionLabel: notificationChannelLabel,
                    ),
                    FieldSpec(
                      'locale',
                      l.notifLanguageCode,
                      required: true,
                      maxLength: 2,
                    ),
                    FieldSpec('subject', l.notifSubject, maxLength: 150),
                    FieldSpec(
                      'body',
                      l.notifMessage,
                      kind: FieldKind.multiline,
                      required: true,
                      maxLength: 1000,
                    ),
                  ],
                );
                if (v == null || !context.mounted) return;
                await runAction(
                  context,
                  action: () async =>
                      repo.sendMap('POST', '/admin/notification-templates', v),
                  success: l.notifTemplateCreated,
                  after: () => _refresh(ref),
                );
              },
            ),
          ),
          const SizedBox(height: EcSpacing.md),
          for (final t in items)
            EcCard(
              key: Key('template-${t['templateId']}'),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${notificationEventLabel(l, t['eventType'])} · ${notificationChannelLabel(l, t['channel'])} · ${context.ltr(t['locale'])}',
                          style: EcTypography.bodyStrong,
                        ),
                        Text('${t['body']}', style: EcTypography.bodySecondary),
                        Text(
                          t['builtin'] == true
                              ? l.notifTemplateBuiltIn('${t['version']}')
                              : l.notifTemplateClinic('${t['version']}'),
                          style: EcTypography.bodySecondary,
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    key: Key('preview-${t['templateId']}'),
                    onPressed: () async {
                      final r = await repo.sendMap(
                        'POST',
                        '/admin/notification-templates/${t['templateId']}/preview',
                        {},
                      );
                      if (!context.mounted) return;
                      await showDialog<void>(
                        context: context,
                        builder: (dctx) => AlertDialog(
                          title: Text(l.notifPreview),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${r['subject']}',
                                style: EcTypography.bodyStrong,
                              ),
                              Text(
                                '${r['body']}',
                                key: const Key('preview-body'),
                              ),
                              const SizedBox(height: EcSpacing.sm),
                              Text(
                                '${r['note']}',
                                style: EcTypography.bodySecondary,
                              ),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(dctx).pop(),
                              child: Text(l.actionClose),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Text(l.notifPreview),
                  ),
                  if (t['builtin'] != true)
                    TextButton(
                      key: Key('edit-${t['templateId']}'),
                      onPressed: () async {
                        final v = await showRecordDialog(
                          context,
                          title: l.notifEditTemplate,
                          note: l.notifEditTemplateNote(
                            (t['version'] as int? ?? 1) + 1,
                          ),
                          initial: {'subject': t['subject'], 'body': t['body']},
                          fields: [
                            FieldSpec(
                              'subject',
                              l.notifSubject,
                              maxLength: 150,
                            ),
                            FieldSpec(
                              'body',
                              l.notifMessage,
                              kind: FieldKind.multiline,
                              required: true,
                              maxLength: 1000,
                            ),
                          ],
                        );
                        if (v == null || !context.mounted) return;
                        await runAction(
                          context,
                          action: () async => repo.sendMap(
                            'PATCH',
                            '/admin/notification-templates/${t['templateId']}',
                            v,
                          ),
                          success: l.notifTemplateSaved,
                          after: () => _refresh(ref),
                        );
                      },
                      child: Text(l.actionEdit),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _Channels extends ConsumerWidget {
  const _Channels();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/admin/notification-channels');
    final repo = ref.read(controlPlaneRepositoryProvider);
    final t = context.l10n;
    return AsyncBody(
      value: ref.watch(listProvider(q)),
      onRetry: () => ref.invalidate(listProvider(q)),
      builder: (items) => Column(
        children: [
          for (final c in items)
            EcCard(
              key: Key('channel-${c['channel']}'),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notificationChannelLabel(t, c['channel']),
                          style: EcTypography.bodyStrong,
                        ),
                        Text(
                          c['configured'] == true
                              ? (c['paused'] == true
                                    ? t.notifChannelPaused
                                    : t.notifChannelConfigured)
                              : t.notifChannelNotConfigured,
                          style: EcTypography.bodySecondary,
                        ),
                      ],
                    ),
                  ),
                  if (c['channel'] != 'in_app')
                    TextButton(
                      key: Key('toggle-${c['channel']}'),
                      onPressed: () => runAction(
                        context,
                        action: () async => repo.sendMap(
                          'POST',
                          '/admin/notification-channels/${c['channel']}/${c['paused'] == true ? 'resume' : 'pause'}',
                          {},
                        ),
                        success: c['paused'] == true
                            ? t.notifChannelResumed
                            : t.notifChannelPausedDone,
                        after: () => _refresh(ref),
                      ),
                      child: Text(
                        c['paused'] == true ? t.notifResume : t.notifPause,
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

int _count(Object? v) => v is num ? v.toInt() : int.tryParse('$v') ?? 0;
