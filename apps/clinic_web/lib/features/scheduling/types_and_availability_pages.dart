import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../clinic_admin/providers.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../imports/import_flow.dart';
import '../imports/import_page.dart';
import '../patients/dialogs.dart';
import '../shared/async_body.dart';
import '../shared/paged_list.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'appointment_type_dialog.dart';
import 'scheduling_providers.dart';

// ------------------------------------------------------ appointment types

class AppointmentTypesPage extends ConsumerWidget {
  const AppointmentTypesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final repo = ref.read(controlPlaneRepositoryProvider);
    final manage = can(ref, ClinicPermission.appointmentTypesManage);
    void reload() {
      ref
        ..invalidate(pagedListProvider)
        ..invalidate(appointmentTypeChoicesProvider)
        ..invalidate(doctorTypeChoicesProvider);
    }

    return ListScreen(
      title: l.navAppointmentTypes,
      subtitle: l.apptTypesSubtitle,
      path: '/appointment-types',
      statusOptions: const ['active', 'inactive'],
      emptyTitle: l.apptTypesEmptyTitle,
      emptyMessage: l.apptTypesEmptyMessage,
      actions: [
        if (manage)
          EcPrimaryButton(
            label: l.apptTypesNew,
            icon: Icons.add,
            compact: true,
            onPressed: () async {
              final r = await showAppointmentTypeDialog(context);
              if (r == null || !context.mounted) return;
              await runAction(
                context,
                action: () => repo.sendMap('POST', '/appointment-types', r),
                success: l.apptTypeCreated,
                after: reload,
              );
            },
          ),
        const ImportButton(ImportTarget.appointmentTypes),
      ],
      rowBuilder: (context, t) => RowCard(
        title: '${t['name']}',
        subtitle: [
          (t['bufferMinutes'] ?? 0) == 0
              ? l.minutesShort(t['durationMinutes'] ?? '')
              : l.apptTypeDurationWithBuffer(
                  t['durationMinutes'] ?? '',
                  t['bufferMinutes'] ?? '',
                ),
          if (t['description'] != null) '${t['description']}',
          ?audienceLabel(l, t),
        ].join(' · '),
        status: t['status'],
        onTap: !manage
            ? () {}
            : () async {
                final active = t['status'] == 'active';
                final choice = await showDialog<String>(
                  context: context,
                  builder: (context) => SimpleDialog(
                    title: Text('${t['name']}'),
                    children: [
                      SimpleDialogOption(
                        onPressed: () => Navigator.of(context).pop('edit'),
                        child: Text(l.actionEdit),
                      ),
                      SimpleDialogOption(
                        onPressed: () => Navigator.of(
                          context,
                        ).pop(active ? 'deactivate' : 'activate'),
                        child: Text(
                          active ? l.actionDeactivate : l.actionActivate,
                        ),
                      ),
                    ],
                  ),
                );
                if (choice == null || !context.mounted) return;
                if (choice == 'edit') {
                  final r = await showAppointmentTypeDialog(
                    context,
                    existing: t,
                  );
                  if (r == null || !context.mounted) return;
                  await runAction(
                    context,
                    action: () => repo.sendMap(
                      'PATCH',
                      '/appointment-types/${t['typeId']}',
                      r,
                    ),
                    success: l.apptTypeUpdated,
                    after: reload,
                  );
                } else {
                  await runAction(
                    context,
                    action: () => repo.sendMap(
                      'POST',
                      '/appointment-types/${t['typeId']}/$choice',
                    ),
                    success: choice == 'activate'
                        ? l.apptTypeActivated
                        : l.apptTypeDeactivated,
                    after: reload,
                  );
                }
              },
      ),
    );
  }
}

// ------------------------------------------------------------ availability

/// Weekday names, Monday first (ISO weekday order of the API).
List<String> _dayNames(AppLocalizations t) => [
  t.weekdayMonday,
  t.weekdayTuesday,
  t.weekdayWednesday,
  t.weekdayThursday,
  t.weekdayFriday,
  t.weekdaySaturday,
  t.weekdaySunday,
];

/// Localized name of a schedule exception type (`doctor_leave` …).
String scheduleExceptionTypeLabel(AppLocalizations t, Object? wire) =>
    switch (wire) {
      'clinic_holiday' => t.schedExceptionClinicHoliday,
      'branch_closure' => t.schedExceptionBranchClosure,
      'emergency_unavailability' => t.schedExceptionEmergency,
      'doctor_leave' => t.schedExceptionDoctorLeave,
      'personal_leave' => t.schedExceptionPersonalLeave,
      'sick_leave' => t.schedExceptionSickLeave,
      'special_working_day' => t.schedExceptionSpecialDay,
      _ => Fmt.humanize(wire),
    };

/// Time ranges for display ("09:00-13:00, 17:00-20:00"), each time in the
/// active language; kept left to right inside right-to-left text.
String _shownRanges(BuildContext context, Object? raw) {
  final text = [
    for (final e in (raw as List? ?? const []))
      '${RegionalDisplay.clock((e as Map)['from'])}-${RegionalDisplay.clock(e['to'])}',
  ].join(', ');
  return text.isEmpty ? text : context.ltr(text);
}

/// "09:00-13:00, 17:00-20:00" → [{from,to}…]; null when malformed.
List<Map<String, String>>? parseRanges(String text) {
  final t = text.trim();
  if (t.isEmpty) return [];
  final out = <Map<String, String>>[];
  for (final part in t.split(',')) {
    final m = RegExp(
      r'^\s*(\d{2}:\d{2})\s*-\s*(\d{2}:\d{2})\s*$',
    ).firstMatch(part);
    if (m == null) return null;
    out.add({'from': m.group(1)!, 'to': m.group(2)!});
  }
  return out;
}

String formatRanges(Object? raw) => [
  for (final e in (raw as List? ?? const []))
    '${(e as Map)['from']}-${e['to']}',
].join(', ');

/// Doctor schedules per branch, the weekly editor, and leave/holidays.
class AvailabilityPage extends ConsumerStatefulWidget {
  const AvailabilityPage({super.key});

  @override
  ConsumerState<AvailabilityPage> createState() => _AvailabilityState();
}

class _AvailabilityState extends ConsumerState<AvailabilityPage> {
  String? _doctor;
  String? _branch;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final branches =
        ref
            .watch(branchChoicesProvider)
            .asData
            ?.value
            .where((b) => b['status'] == 'active')
            .toList() ??
        const <Json>[];
    final doctorValue = ref.watch(doctorChoicesProvider(_branch));
    final doctors = doctorValue.asData?.value ?? const <Json>[];
    final manage =
        can(ref, ClinicPermission.availabilityManage) ||
        can(ref, ClinicPermission.availabilityManageOwn);
    final repo = ref.read(controlPlaneRepositoryProvider);
    final schedQ = _doctor == null
        ? null
        : Query('/doctors/$_doctor/availability', {'limit': '50'});
    final excQ = _doctor == null
        ? null
        : Query('/doctors/$_doctor/schedule-exceptions', {
            'limit': '50',
            'from': isoDate(DateTime.now()),
          });
    final holidayQ = _branch == null
        ? null
        // branch-wide records only: a doctor's leave belongs to the doctor
        // card above, and is cancelled through the doctor's route
        : Query('/schedule-exceptions', {
            'limit': '50',
            'scope': 'branch',
            'branchId': _branch!,
            'from': isoDate(DateTime.now()),
          });

    // After any schedule, leave or holiday change: this page's schedule and
    // exception lists, and any booking times already loaded, are stale.
    // QA saw the card keep "No schedule yet" after a save although the new
    // list had arrived (re-selecting the doctor showed it), so the page does
    // not rely on change notifications alone: it waits for this doctor's and
    // branch's fresh lists and then rebuilds itself.
    Future<void> reload() async {
      ref
        ..invalidate(listProvider)
        ..invalidate(rangeProvider)
        ..invalidate(slotsProvider);
      for (final q in [schedQ, excQ, holidayQ]) {
        if (q == null) continue;
        try {
          await ref.read(listProvider(q).future);
        } on Object {
          // the card shows the error and a retry button
        }
      }
      if (mounted) setState(() {});
    }

    Future<void> editSchedule(Json? existing) async {
      final result = await showDialog<Map<String, Object?>>(
        context: context,
        builder: (context) => _WeeklyDialog(
          existing: existing,
          branches: branches,
          branch: _branch,
        ),
      );
      if (result == null || !context.mounted) return;
      await runAction(
        context,
        action: () => existing == null
            ? repo.sendMap('POST', '/doctors/$_doctor/availability', result)
            : repo.sendMap(
                'PATCH',
                '/doctors/$_doctor/availability/${existing['scheduleId']}',
                result,
              ),
        success: l.schedSaved,
        after: reload,
      );
    }

    Future<void> addException({required bool branchWide}) async {
      final branchId =
          _branch ??
          (branches.length == 1 ? '${branches.single['branchId']}' : null);
      if (branchId == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.schedChooseBranchFirst)));
        return;
      }
      final r = await showRecordDialog(
        context,
        title: branchWide ? l.schedBranchHolidayTitle : l.schedDoctorLeaveTitle,
        confirmLabel: l.actionAdd,
        note: l.schedExceptionNote,
        fields: [
          FieldSpec(
            'type',
            l.fieldType,
            kind: FieldKind.choice,
            required: true,
            options: branchWide
                ? const [
                    'clinic_holiday',
                    'branch_closure',
                    'emergency_unavailability',
                  ]
                : const [
                    'doctor_leave',
                    'personal_leave',
                    'sick_leave',
                    'emergency_unavailability',
                    'special_working_day',
                  ],
            optionLabel: scheduleExceptionTypeLabel,
          ),
          FieldSpec(
            'startDate',
            l.schedFirstDay,
            kind: FieldKind.date,
            required: true,
          ),
          FieldSpec('endDate', l.schedLastDayOptional, kind: FieldKind.date),
          FieldSpec('fromTime', l.schedOnlyFrom, maxLength: 5),
          FieldSpec('toTime', l.schedOnlyUntil, maxLength: 5),
          if (!branchWide)
            FieldSpec('sessions', l.schedSpecialDayHours, maxLength: 80),
          FieldSpec('reason', l.fieldReason, required: true, maxLength: 300),
        ],
      );
      if (r == null || !context.mounted) return;
      final body = <String, Object?>{
        'branchId': branchId,
        'type': r['type'],
        'startDate': r['startDate'],
        'endDate': r['endDate'] ?? r['startDate'],
        'reason': r['reason'],
        if (r['fromTime'] != null && r['toTime'] != null) ...{
          'fullDay': false,
          'fromTime': r['fromTime'],
          'toTime': r['toTime'],
        },
        if (r['sessions'] != null) 'sessions': parseRanges('${r['sessions']}'),
      };
      try {
        final out = await repo.sendMap(
          'POST',
          branchWide
              ? '/schedule-exceptions'
              : '/doctors/$_doctor/schedule-exceptions',
          body,
        );
        await reload();
        final affected = (out['affectedAppointments'] as List?) ?? const [];
        if (affected.isNotEmpty && context.mounted) {
          await showDialog<void>(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(l.schedAffectedTitle(affected.length)),
              content: SizedBox(
                width: 460,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    EcInlineMessage(
                      tone: EcStatusTone.warning,
                      message: l.schedAffectedMessage,
                    ),
                    const SizedBox(height: EcSpacing.md),
                    for (final a in affected.cast<Map<String, Object?>>())
                      Text(
                        '${RegionalDisplay.shortDate(a['localDate'])} '
                        '${RegionalDisplay.clock(a['startTime'])} · '
                        '${a['patientName']} · ${context.ltr(a['reference'])}',
                      ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l.actionClose),
                ),
              ],
            ),
          );
        } else if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l.schedSavedShort)));
        }
      } on ApiFailure catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(failureText(e, context.l10n)),
              backgroundColor: EcColors.error,
            ),
          );
        }
      }
    }

    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(title: l.schedTitle, subtitle: l.schedSubtitle),
        Wrap(
          spacing: EcSpacing.lg,
          runSpacing: EcSpacing.md,
          children: [
            SizedBox(
              width: 260,
              child: EcDropdown<String>(
                label: l.fieldBranch,
                items: [for (final b in branches) '${b['branchId']}'],
                value: _branch,
                itemLabel: (id) =>
                    '${branches.firstWhere((b) => b['branchId'] == id)['name']}',
                onChanged: (v) => setState(() {
                  _branch = v;
                  _doctor = null;
                }),
              ),
            ),
            SizedBox(
              width: 280,
              child: EcDropdown<String>(
                key: const Key('availability-doctor'),
                label: l.fieldDoctor,
                items: [for (final d in doctors) '${d['doctorId']}'],
                value: doctors.any((d) => d['doctorId'] == _doctor)
                    ? _doctor
                    : null,
                // a field with no items ignores clicks: say why instead
                isLoading: doctorValue.isLoading && !doctorValue.hasValue,
                loadingText: l.schedLoadingDoctors,
                emptyText: doctorValue.hasError
                    ? l.schedDoctorsLoadFailed
                    : _branch == null
                    ? l.schedNoDoctorsYet
                    : l.schedNoDoctorsAtBranch,
                itemLabel: (id) =>
                    '${doctors.firstWhere((d) => d['doctorId'] == id)['fullName']}',
                onChanged: (v) => setState(() => _doctor = v),
              ),
            ),
          ],
        ),
        const SizedBox(height: EcSpacing.lg),
        if (_doctor == null)
          EcEmptyState(
            title: l.schedChooseDoctorTitle,
            message: l.schedChooseDoctorMessage,
          )
        else ...[
          Section(
            title: l.schedWeeklyTitle,
            trailing: manage
                ? SizedBox(
                    width: 300,
                    child: EcPrimaryButton(
                      label: l.schedNew,
                      compact: true,
                      icon: Icons.add,
                      onPressed: () => editSchedule(null),
                    ),
                  )
                : null,
            child: AsyncBody(
              value: ref.watch(listProvider(schedQ!)),
              onRetry: () => ref.invalidate(listProvider(schedQ)),
              builder: (rows) => rows.isEmpty
                  ? Text(l.schedNone)
                  : Column(
                      children: [
                        for (final s in rows)
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: EcSpacing.sm,
                            ),
                            child: EcCard(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          s['effectiveTo'] == null
                                              ? l.schedFrom(
                                                  _branchName(
                                                    branches,
                                                    s['branchId'],
                                                  ),
                                                  RegionalDisplay.shortDate(
                                                    s['effectiveFrom'],
                                                  ),
                                                )
                                              : l.schedFromTo(
                                                  _branchName(
                                                    branches,
                                                    s['branchId'],
                                                  ),
                                                  RegionalDisplay.shortDate(
                                                    s['effectiveFrom'],
                                                  ),
                                                  RegionalDisplay.shortDate(
                                                    s['effectiveTo'],
                                                  ),
                                                ),
                                          style: EcTypography.bodyStrong,
                                        ),
                                      ),
                                      statusChip(s['status']),
                                    ],
                                  ),
                                  for (var d = 1; d <= 7; d++)
                                    Text(
                                      l.schedDayHours(
                                        _dayNames(l)[d - 1],
                                        _dayText(context, s, d),
                                      ),
                                      style: EcTypography.bodySecondary,
                                    ),
                                  Text(
                                    l.schedDefaults(
                                      s['defaultDurationMinutes'] ?? '',
                                      s['bufferMinutes'] ?? '',
                                      s['maxPerSlot'] ?? '',
                                      context.ltr(s['timezone']),
                                    ),
                                    style: EcTypography.helper,
                                  ),
                                  if (manage && s['status'] == 'active')
                                    Row(
                                      children: [
                                        TextButton(
                                          onPressed: () => editSchedule(s),
                                          child: Text(l.actionEdit),
                                        ),
                                        TextButton(
                                          onPressed: () async {
                                            final ok =
                                                await showEcConfirmDialog(
                                                  context,
                                                  title: l.schedEndTitle,
                                                  message: l.schedEndMessage,
                                                  confirmLabel:
                                                      l.schedEndAction,
                                                  destructive: true,
                                                );
                                            if (!ok || !context.mounted) return;
                                            await runAction(
                                              context,
                                              action: () => repo
                                                  .deleteAt(
                                                    '/doctors/$_doctor/availability/${s['scheduleId']}',
                                                  )
                                                  .then((_) {}),
                                              success: l.schedEnded,
                                              after: reload,
                                            );
                                          },
                                          child: Text(l.schedEndAction),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
            ),
          ),
          Section(
            title: l.schedLeaveTitle,
            trailing: manage
                ? SizedBox(
                    width: 300,
                    child: EcSecondaryButton(
                      label: l.schedAddLeave,
                      compact: true,
                      icon: Icons.event_busy,
                      onPressed: () => addException(branchWide: false),
                    ),
                  )
                : null,
            child: _ExceptionList(
              query: excQ!,
              manage: manage,
              doctorId: _doctor,
              onChanged: reload,
            ),
          ),
        ],
        if (_branch != null)
          Section(
            title: l.schedHolidaysTitle,
            trailing: can(ref, ClinicPermission.availabilityManage)
                ? SizedBox(
                    width: 300,
                    child: EcSecondaryButton(
                      label: l.schedAddHoliday,
                      compact: true,
                      icon: Icons.beach_access_outlined,
                      onPressed: () => addException(branchWide: true),
                    ),
                  )
                : null,
            child: _ExceptionList(
              query: holidayQ!,
              manage: can(ref, ClinicPermission.availabilityManage),
              doctorId: null,
              onChanged: reload,
            ),
          ),
      ],
    );
  }

  static String _branchName(List<Json> branches, Object? id) {
    for (final b in branches) {
      if (b['branchId'] == id) return '${b['name']}';
    }
    return '$id';
  }

  static String _dayText(BuildContext context, Json s, int d) {
    final l = context.l10n;
    final day = (s['weeklyHours'] as Map?)?['$d'] as Map?;
    final sessions = _shownRanges(context, day?['sessions']);
    if (sessions.isEmpty) return l.schedClosed;
    final breaks = _shownRanges(context, day?['breaks']);
    return breaks.isEmpty
        ? sessions
        : l.schedSessionsWithBreaks(sessions, breaks);
  }
}

class _ExceptionList extends ConsumerWidget {
  const _ExceptionList({
    required this.query,
    required this.manage,
    required this.doctorId,
    required this.onChanged,
  });

  final Query query;
  final bool manage;
  final String? doctorId;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final repo = ref.read(controlPlaneRepositoryProvider);
    return AsyncBody(
      value: ref.watch(listProvider(query)),
      onRetry: () => ref.invalidate(listProvider(query)),
      builder: (rows) {
        final active = rows.where((e) => e['status'] == 'active').toList();
        if (active.isEmpty) return Text(l.schedNothingUpcoming);
        return Column(
          children: [
            for (final e in active)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(_exceptionTitle(context, e)),
                subtitle: Text(
                  [
                    '${e['reason']}',
                    if (e['approval'] == 'self_declared')
                      l.schedDeclaredByDoctor,
                  ].join(' · '),
                ),
                trailing: manage
                    ? TextButton(
                        onPressed: () async {
                          final ok = await showEcConfirmDialog(
                            context,
                            title: l.schedCancelEntryTitle,
                            message: l.schedCancelEntryMessage,
                            confirmLabel: l.schedCancelEntryAction,
                            destructive: true,
                          );
                          if (!ok || !context.mounted) return;
                          await runAction(
                            context,
                            action: () => repo
                                .deleteAt(
                                  doctorId == null
                                      ? '/schedule-exceptions/${e['exceptionId']}'
                                      : '/doctors/$doctorId/schedule-exceptions/${e['exceptionId']}',
                                )
                                .then((_) {}),
                            success: l.schedEntryCancelled,
                            after: onChanged,
                          );
                        },
                        child: Text(l.cancel),
                      )
                    : null,
              ),
          ],
        );
      },
    );
  }
}

/// "Doctor leave: 2 Jun 2026 to 4 Jun 2026 (09:00-13:00)".
String _exceptionTitle(BuildContext context, Json e) {
  final l = context.l10n;
  final type = scheduleExceptionTypeLabel(l, e['type']);
  final start = RegionalDisplay.shortDate(e['startDate']);
  final days = e['endDate'] == null || e['endDate'] == e['startDate']
      ? l.schedExceptionDay(type, start)
      : l.schedExceptionDays(
          type,
          start,
          RegionalDisplay.shortDate(e['endDate']),
        );
  if (e['fullDay'] != false || e['fromTime'] == null) return days;
  return l.schedExceptionHours(
    days,
    context.ltr(
      '${RegionalDisplay.clock(e['fromTime'])}-${RegionalDisplay.clock(e['toTime'])}',
    ),
  );
}

/// Weekly editor: one line per day with sessions and breaks as time ranges.
class _WeeklyDialog extends StatefulWidget {
  const _WeeklyDialog({
    required this.existing,
    required this.branches,
    required this.branch,
  });

  final Json? existing;
  final List<Json> branches;
  final String? branch;

  @override
  State<_WeeklyDialog> createState() => _WeeklyDialogState();
}

class _WeeklyDialogState extends State<_WeeklyDialog> {
  final _form = GlobalKey<FormState>();
  late final List<TextEditingController> _sessions;
  late final List<TextEditingController> _breaks;
  final _duration = TextEditingController(text: '15');
  final _buffer = TextEditingController(text: '0');
  final _capacity = TextEditingController(text: '1');
  final _from = TextEditingController();
  final _to = TextEditingController();
  String? _branch;

  @override
  void initState() {
    super.initState();
    final w = widget.existing?['weeklyHours'] as Map?;
    _sessions = [
      for (var d = 1; d <= 7; d++)
        TextEditingController(
          text: formatRanges((w?['$d'] as Map?)?['sessions']),
        ),
    ];
    _breaks = [
      for (var d = 1; d <= 7; d++)
        TextEditingController(
          text: formatRanges((w?['$d'] as Map?)?['breaks']),
        ),
    ];
    if (widget.existing != null) {
      _duration.text = '${widget.existing!['defaultDurationMinutes']}';
      _buffer.text = '${widget.existing!['bufferMinutes']}';
      _capacity.text = '${widget.existing!['maxPerSlot']}';
      _from.text = '${widget.existing!['effectiveFrom']}';
      _to.text = '${widget.existing!['effectiveTo'] ?? ''}';
      _branch = widget.existing!['branchId'] as String?;
    } else {
      _branch =
          widget.branch ??
          (widget.branches.length == 1
              ? '${widget.branches.single['branchId']}'
              : null);
      _from.text = isoDate(DateTime.now());
    }
  }

  @override
  void dispose() {
    for (final c in [
      ..._sessions,
      ..._breaks,
      _duration,
      _buffer,
      _capacity,
      _from,
      _to,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _ranges(String? v) =>
      parseRanges(v ?? '') == null ? context.l10n.schedRangesInvalid : null;

  void _submit() {
    if (!_form.currentState!.validate()) return;
    final weekly = <String, Object?>{
      for (var d = 1; d <= 7; d++)
        '$d': {
          'sessions': parseRanges(_sessions[d - 1].text),
          'breaks': parseRanges(_breaks[d - 1].text),
        },
    };
    Navigator.of(context).pop({
      if (widget.existing == null) 'branchId': _branch,
      'weeklyHours': weekly,
      'defaultDurationMinutes': int.tryParse(_duration.text) ?? 15,
      'bufferMinutes': int.tryParse(_buffer.text) ?? 0,
      'maxPerSlot': int.tryParse(_capacity.text) ?? 1,
      'effectiveFrom': _from.text.trim(),
      if (_to.text.trim().isNotEmpty) 'effectiveTo': _to.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(
      widget.existing == null
          ? context.l10n.schedNewWeekly
          : context.l10n.schedEditWeekly,
    ),
    content: SizedBox(
      width: 640,
      child: Form(
        key: _form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EcInlineMessage(
                tone: EcStatusTone.info,
                message: context.l10n.schedWeeklyHelp,
              ),
              const SizedBox(height: EcSpacing.md),
              if (widget.existing == null)
                EcDropdown<String>(
                  label: context.l10n.fieldBranch,
                  items: [for (final b in widget.branches) '${b['branchId']}'],
                  value: _branch,
                  itemLabel: (id) =>
                      '${widget.branches.firstWhere((b) => b['branchId'] == id)['name']}',
                  validator: (v) =>
                      v == null ? context.l10n.schedChooseBranch : null,
                  onChanged: (v) => setState(() => _branch = v),
                ),
              for (var d = 0; d < 7; d++)
                Padding(
                  padding: const EdgeInsets.only(top: EcSpacing.md),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 90,
                        child: Text(
                          _dayNames(context.l10n)[d],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Expanded(
                        child: EcTextField(
                          label: context.l10n.schedSessions,
                          controller: _sessions[d],
                          validator: _ranges,
                          maxLength: 60,
                        ),
                      ),
                      const SizedBox(width: EcSpacing.md),
                      Expanded(
                        child: EcTextField(
                          label: context.l10n.schedBreaks,
                          controller: _breaks[d],
                          validator: _ranges,
                          maxLength: 60,
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: EcSpacing.md),
              Wrap(
                spacing: EcSpacing.md,
                runSpacing: EcSpacing.md,
                children: [
                  SizedBox(
                    width: 140,
                    child: EcTextField(
                      label: context.l10n.schedSlotMin,
                      controller: _duration,
                      maxLength: 3,
                    ),
                  ),
                  SizedBox(
                    width: 140,
                    child: EcTextField(
                      label: context.l10n.schedBufferMin,
                      controller: _buffer,
                      maxLength: 3,
                    ),
                  ),
                  SizedBox(
                    width: 140,
                    child: EcTextField(
                      label: context.l10n.schedPerSlot,
                      controller: _capacity,
                      maxLength: 2,
                    ),
                  ),
                  SizedBox(
                    width: 180,
                    child: EcTextField(
                      label: context.l10n.schedEffectiveFrom,
                      controller: _from,
                      maxLength: 10,
                    ),
                  ),
                  SizedBox(
                    width: 180,
                    child: EcTextField(
                      label: context.l10n.schedUntilOptional,
                      controller: _to,
                      maxLength: 10,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(context.l10n.cancel),
      ),
      EcPrimaryButton(
        label: context.l10n.schedSaveSchedule,
        compact: true,
        onPressed: _submit,
      ),
    ],
  );
}
