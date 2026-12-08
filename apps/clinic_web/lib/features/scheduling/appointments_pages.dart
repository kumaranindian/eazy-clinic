import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../clinic_admin/providers.dart';
import '../control_plane/data/control_plane_repository.dart';
import '../patients/dialogs.dart';
import '../shared/async_body.dart';
import '../shared/ui_helpers.dart';
import '../shared/ui_kit.dart';
import 'scheduling_providers.dart';

const _statuses = [
  'pending',
  'confirmed',
  'checked_in',
  'in_progress',
  'completed',
  'cancelled',
  'rescheduled',
  'no_show',
];

EcStatusTone _tone(Object? s) => switch (s) {
  'completed' => EcStatusTone.success,
  'cancelled' || 'no_show' => EcStatusTone.error,
  'rescheduled' || 'pending' => EcStatusTone.warning,
  'checked_in' || 'in_progress' => EcStatusTone.info,
  _ => EcStatusTone.neutral,
};

/// Status chip of an appointment, in the user's language.
Widget apptStatus(Object? s) => Builder(
  builder: (context) =>
      EcStatusChip(label: statusLabel(context.l10n, s), tone: _tone(s)),
);

/// Where a booking came from (`walk_in`, `patient_app` …), or who
/// cancelled it, in the user's language.
String appointmentSourceLabel(AppLocalizations t, Object? wire) =>
    switch (wire) {
      'walk_in' => t.apptSourceWalkIn,
      'patient_app' => t.apptSourcePatientApp,
      'clinic_admin' => t.apptSourceClinicAdmin,
      'doctor' => t.apptSourceDoctor,
      'reception' => t.apptSourceReception,
      'queue' => t.apptSourceQueue,
      'patient' => t.apptSourcePatient,
      'clinic' => t.apptSourceClinic,
      'system' => t.apptSourceSystem,
      _ => Fmt.humanize(wire),
    };

/// A booking's date and time span ("8 Dec 2026 09:00–09:15").
String _when(BuildContext context, Json a) =>
    '${RegionalDisplay.shortDate(a['localDate'])} '
    '${context.ltr(RegionalDisplay.clockRange(a['startTime'], a['endTime']))}';

String _monday(DateTime d) =>
    isoDate(d.subtract(Duration(days: d.weekday - 1)));

/// Appointments: day, week and month calendars plus a list. The backend does
/// all filtering, slot calculation and conflict marking; this page only shows
/// what it returns.
class AppointmentsPage extends ConsumerStatefulWidget {
  const AppointmentsPage({this.attentionOnly = false, super.key});

  /// Opens on upcoming bookings that clash with leave or holidays (the
  /// "Review" link of the clinic overview).
  final bool attentionOnly;

  @override
  ConsumerState<AppointmentsPage> createState() => _AppointmentsState();
}

class _AppointmentsState extends ConsumerState<AppointmentsPage> {
  DateTime _date = DateTime.now();
  String _view = 'day';
  String? _doctor;
  String? _status;
  String? _branch;
  String _q = '';
  late bool _attention = widget.attentionOnly;

  (String, String) get _range {
    switch (_view) {
      case 'week':
        final m = DateTime.parse('${_monday(_date)}T00:00:00');
        return (isoDate(m), isoDate(m.add(const Duration(days: 6))));
      case 'month':
        final first = DateTime(_date.year, _date.month);
        final last = DateTime(_date.year, _date.month + 1, 0);
        return (isoDate(first), isoDate(last));
      case 'list':
        return (isoDate(_date), isoDate(_date.add(const Duration(days: 13))));
      default:
        return (isoDate(_date), isoDate(_date));
    }
  }

  void _shift(int dir) => setState(() {
    _date = switch (_view) {
      'week' => _date.add(Duration(days: 7 * dir)),
      'month' => DateTime(_date.year, _date.month + dir, 1),
      'list' => _date.add(Duration(days: 14 * dir)),
      _ => _date.add(Duration(days: dir)),
    };
  });

  @override
  Widget build(BuildContext context) {
    final active = ref.watch(activeBranchProvider);
    final branchChoices =
        ref.watch(branchChoicesProvider).asData?.value ?? const <Json>[];
    final branch =
        _branch ??
        active ??
        (branchChoices.length == 1
            ? '${branchChoices.single['branchId']}'
            : null);
    final doctors =
        ref.watch(doctorChoicesProvider(branch)).asData?.value ??
        const <Json>[];
    final (from, to) = _range;
    final query = Query('/appointments', {
      // attention: every upcoming flagged booking, whatever the calendar shows
      'from': _attention ? isoDate(DateTime.now()) : from,
      'to': _attention ? '' : to,
      'needsAttention': _attention ? 'true' : '',
      'branchId': branch ?? '',
      'doctorId': _doctor ?? '',
      'status': _status ?? '',
      'q': _q,
    });
    // every page of the range: calendars must not lose a busy day's tail
    final data = ref.watch(rangeProvider(query));
    final l = context.l10n;

    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: l.navAppointments,
          subtitle: l.apptSubtitle,
          actions: [
            if (can(ref, ClinicPermission.appointmentsBook)) ...[
              EcPrimaryButton(
                label: l.bookAppointment,
                icon: Icons.add,
                compact: true,
                onPressed: () => context.go('/clinic/appointments/new'),
              ),
              EcSecondaryButton(
                label: l.apptWalkIn,
                icon: Icons.directions_walk,
                compact: true,
                onPressed: () => context.go('/clinic/appointments/walk-in'),
              ),
            ],
          ],
        ),
        Wrap(
          spacing: EcSpacing.md,
          runSpacing: EcSpacing.md,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'day', label: Text(l.apptViewDay)),
                ButtonSegment(value: 'week', label: Text(l.apptViewWeek)),
                ButtonSegment(value: 'month', label: Text(l.apptViewMonth)),
                ButtonSegment(value: 'list', label: Text(l.apptViewList)),
              ],
              selected: {_view},
              onSelectionChanged: (s) => setState(() => _view = s.first),
            ),
            IconButton(
              tooltip: l.actionPrevious,
              onPressed: () => _shift(-1),
              icon: const Icon(Icons.chevron_left),
            ),
            Text(
              _view == 'day'
                  ? RegionalDisplay.calendarDate(isoDate(_date))
                  : _view == 'month'
                  ? RegionalDisplay.monthYear(from)
                  : l.apptRangeLabel(
                      RegionalDisplay.shortDate(from),
                      RegionalDisplay.shortDate(to),
                    ),
              key: const Key('calendar-range'),
              style: EcTypography.bodyStrong,
            ),
            IconButton(
              tooltip: l.actionNext,
              onPressed: () => _shift(1),
              icon: const Icon(Icons.chevron_right),
            ),
            TextButton(
              onPressed: () => setState(() => _date = DateTime.now()),
              child: Text(l.actionToday),
            ),
          ],
        ),
        const SizedBox(height: EcSpacing.md),
        Wrap(
          spacing: EcSpacing.md,
          runSpacing: EcSpacing.md,
          children: [
            if (active == null)
              SizedBox(
                width: 220,
                child: EcDropdown<String>(
                  label: l.fieldBranch,
                  items: [for (final b in branchChoices) '${b['branchId']}'],
                  value: _branch,
                  itemLabel: (id) =>
                      '${branchChoices.firstWhere((b) => b['branchId'] == id)['name']}',
                  onChanged: (v) => setState(() {
                    _branch = v;
                    _doctor = null;
                  }),
                ),
              ),
            SizedBox(
              width: 240,
              child: EcDropdown<String>(
                label: l.fieldDoctor,
                items: [for (final d in doctors) '${d['doctorId']}'],
                value: doctors.any((d) => d['doctorId'] == _doctor)
                    ? _doctor
                    : null,
                itemLabel: (id) =>
                    '${doctors.firstWhere((d) => d['doctorId'] == id)['fullName']}',
                onChanged: (v) => setState(() => _doctor = v),
              ),
            ),
            SizedBox(
              width: 200,
              child: EcDropdown<String>(
                label: l.fieldStatus,
                items: _statuses,
                value: _status,
                itemLabel: (s) => statusLabel(l, s),
                onChanged: (v) => setState(() => _status = v),
              ),
            ),
            SizedBox(
              width: 260,
              child: EcTextField(
                label: l.apptSearchLabel,
                maxLength: 60,
                onChanged: (v) => setState(() => _q = v.trim()),
              ),
            ),
            if (_doctor != null || _status != null)
              TextButton(
                onPressed: () => setState(() {
                  _doctor = null;
                  _status = null;
                }),
                child: Text(l.actionClearFilters),
              ),
          ],
        ),
        const SizedBox(height: EcSpacing.lg),
        if (_attention) ...[
          Row(
            key: const Key('attention-filter'),
            children: [
              Expanded(
                child: EcInlineMessage(
                  tone: EcStatusTone.warning,
                  message: l.apptAttentionNote,
                ),
              ),
              const SizedBox(width: EcSpacing.md),
              TextButton(
                onPressed: () => setState(() => _attention = false),
                child: Text(l.actionShowAll),
              ),
            ],
          ),
          const SizedBox(height: EcSpacing.lg),
        ],
        if (_view == 'day' && _doctor != null && branch != null)
          _DayAvailability(
            branch: branch,
            doctor: _doctor!,
            date: isoDate(_date),
          ),
        AsyncBody(
          value: data,
          onRetry: () => ref.invalidate(rangeProvider(query)),
          builder: (range) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (range.truncated)
                Padding(
                  key: const Key('range-truncated'),
                  padding: const EdgeInsets.only(bottom: EcSpacing.md),
                  child: EcInlineMessage(
                    tone: EcStatusTone.warning,
                    message: l.apptRangeTruncated(range.rows.length),
                  ),
                ),
              switch (_attention ? 'list' : _view) {
                'month' => _MonthGrid(
                  rows: range.rows,
                  month: _date,
                  onPick: (d) => setState(() {
                    _date = d;
                    _view = 'day';
                  }),
                ),
                'week' => _WeekColumns(rows: range.rows, start: _monday(_date)),
                _ => _AppointmentRows(rows: range.rows),
              },
            ],
          ),
        ),
      ],
    );
  }
}

/// Availability of one doctor on one day: open slots, breaks and blocks.
class _DayAvailability extends ConsumerWidget {
  const _DayAvailability({
    required this.branch,
    required this.doctor,
    required this.date,
  });

  final String branch;
  final String doctor;
  final String date;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = Query('/appointments/available-slots', {
      'branchId': branch,
      'doctorId': doctor,
      'date': date,
    });
    final v = ref.watch(slotsProvider(q));
    final l = context.l10n;
    return v.when(
      loading: () => const SizedBox.shrink(),
      error: (e, _) => Padding(
        padding: const EdgeInsets.only(bottom: EcSpacing.md),
        child: EcInlineMessage(
          tone: EcStatusTone.info,
          message: e is ApiFailure
              ? e.displayMessage
              : l.apptNoAvailabilityInfo,
        ),
      ),
      data: (d) {
        final day = (d['day'] as Map?) ?? const {};
        final slots = ((d['slots'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        String ranges(Object? list) => context.ltr(
          ((list as List?) ?? const [])
              .map(
                (e) =>
                    '${RegionalDisplay.clock((e as Map)['from'])}-'
                    '${RegionalDisplay.clock(e['to'])}',
              )
              .join(', '),
        );
        return Section(
          title: l.navAvailability,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (day['closed'] == true)
                EcInlineMessage(
                  tone: EcStatusTone.warning,
                  message: '${day['reason'] ?? l.apptNotAvailable}',
                )
              else ...[
                Text(l.apptWorking(ranges(day['sessions']))),
                if ((day['breaks'] as List?)?.isNotEmpty ?? false)
                  Text(
                    l.apptBreaksLine(ranges(day['breaks'])),
                    style: EcTypography.bodySecondary,
                  ),
                if ((day['blocked'] as List?)?.isNotEmpty ?? false)
                  Text(
                    l.apptBlockedLine(ranges(day['blocked'])),
                    style: EcTypography.bodySecondary,
                  ),
                const SizedBox(height: EcSpacing.sm),
                Wrap(
                  spacing: EcSpacing.sm,
                  runSpacing: EcSpacing.sm,
                  children: [
                    for (final s in slots)
                      ActionChip(
                        label: Text(RegionalDisplay.clock(s['startTime'])),
                        onPressed: () => context.go(
                          '/clinic/appointments/new?branchId=$branch&doctorId=$doctor&date=$date&time=${s['startTime']}',
                        ),
                      ),
                    if (slots.isEmpty) Text(l.apptNoOpenSlots),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

bool _overlap(Map<String, Object?> a, Map<String, Object?> b) =>
    a['localDate'] == b['localDate'] &&
    a['doctorId'] == b['doctorId'] &&
    '${a['startTime']}'.compareTo('${b['endTime']}') < 0 &&
    '${b['startTime']}'.compareTo('${a['endTime']}') < 0;

class _AppointmentRows extends StatelessWidget {
  const _AppointmentRows({required this.rows});

  final List<Json> rows;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (rows.isEmpty) {
      return EcEmptyState(
        title: l.apptNoAppointmentsTitle,
        message: l.apptNoAppointmentsMessage,
      );
    }
    final live = rows
        .where(
          (r) => !const {
            'cancelled',
            'rescheduled',
            'no_show',
          }.contains(r['status']),
        )
        .toList();
    return Column(
      children: [
        for (final a in rows)
          Padding(
            padding: const EdgeInsets.only(bottom: EcSpacing.sm),
            child: EcCard(
              onTap: () =>
                  context.go('/clinic/appointments/${a['appointmentId']}'),
              child: Row(
                children: [
                  SizedBox(
                    width: 130,
                    child: Text(
                      '${RegionalDisplay.shortDate(a['localDate'])}\n'
                      '${context.ltr(RegionalDisplay.clockRange(a['startTime'], a['endTime']))}',
                      style: EcTypography.bodyStrong,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${a['patientName']} · ${context.ltr(a['patientMrn'])}',
                          style: EcTypography.bodyStrong,
                        ),
                        Text(
                          [
                            '${a['doctorName']}',
                            '${a['typeName']}',
                            appointmentSourceLabel(l, a['source']),
                            if (a['tokenDisplay'] != null)
                              l.apptToken(context.ltr(a['tokenDisplay'])),
                          ].join(' · '),
                          style: EcTypography.bodySecondary,
                        ),
                      ],
                    ),
                  ),
                  if (a['needsAttention'] == true)
                    Tooltip(
                      message: l.apptNeedsAttentionTooltip,
                      child: const Icon(
                        Icons.warning_amber,
                        color: EcColors.warning,
                      ),
                    ),
                  if (live.any(
                    (o) => o != a && live.contains(a) && _overlap(a, o),
                  ))
                    Tooltip(
                      message: l.apptOverlapTooltip,
                      child: const Icon(
                        Icons.error_outline,
                        color: EcColors.error,
                      ),
                    ),
                  const SizedBox(width: EcSpacing.sm),
                  apptStatus(a['status']),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _WeekColumns extends StatelessWidget {
  const _WeekColumns({required this.rows, required this.start});

  final List<Json> rows;
  final String start;

  @override
  Widget build(BuildContext context) {
    final days = [
      for (var i = 0; i < 7; i++)
        isoDate(DateTime.parse('${start}T00:00:00').add(Duration(days: i))),
    ];
    return Wrap(
      spacing: EcSpacing.sm,
      runSpacing: EcSpacing.sm,
      children: [
        for (final d in days)
          SizedBox(
            width: 220,
            child: EcCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    // the day's count, so it can be checked against the list
                    '${RegionalDisplay.calendarDate(d)} · '
                    '${RegionalDisplay.number(rows.where((r) => r['localDate'] == d).length)}',
                    key: Key('week-day-$d'),
                    style: EcTypography.bodyStrong,
                  ),
                  const Divider(),
                  // every booking of the day (no cap), in time order
                  for (final a in rows.where((r) => r['localDate'] == d))
                    InkWell(
                      key: Key('week-appt-${a['appointmentId']}'),
                      onTap: () => context.go(
                        '/clinic/appointments/${a['appointmentId']}',
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Text(
                          _weekLine(context, a),
                          overflow: TextOverflow.ellipsis,
                          style:
                              const {
                                'cancelled',
                                'rescheduled',
                              }.contains(a['status'])
                              ? EcTypography.bodySecondary.copyWith(
                                  decoration: TextDecoration.lineThrough,
                                )
                              : null,
                        ),
                      ),
                    ),
                  if (rows.every((r) => r['localDate'] != d))
                    Text('—', style: EcTypography.bodySecondary),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// "09:00 Asha Patil", plus "(cancelled)" for released bookings.
String _weekLine(BuildContext context, Json a) {
  final line = '${RegionalDisplay.clock(a['startTime'])} ${a['patientName']}';
  if (!const {'cancelled', 'no_show', 'rescheduled'}.contains(a['status'])) {
    return line;
  }
  final l = context.l10n;
  return l.apptWeekRowStatus(line, statusLabel(l, a['status']).toLowerCase());
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({
    required this.rows,
    required this.month,
    required this.onPick,
  });

  final List<Json> rows;
  final DateTime month;
  final void Function(DateTime) onPick;

  @override
  Widget build(BuildContext context) {
    final first = DateTime(month.year, month.month);
    final days = DateTime(month.year, month.month + 1, 0).day;
    final counts = <String, int>{};
    for (final r in rows) {
      if (!const {'cancelled', 'rescheduled'}.contains(r['status'])) {
        counts['${r['localDate']}'] = (counts['${r['localDate']}'] ?? 0) + 1;
      }
    }
    return Wrap(
      spacing: EcSpacing.sm,
      runSpacing: EcSpacing.sm,
      children: [
        for (var d = 1; d <= days; d++)
          SizedBox(
            width: 96,
            child: EcCard(
              onTap: () => onPick(DateTime(first.year, first.month, d)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    RegionalDisplay.number(d),
                    style: EcTypography.bodyStrong,
                  ),
                  // shrinks (never cut) when the word is long, as in Tamil
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      context.l10n.apptBookedCount(
                        counts[isoDate(DateTime(first.year, first.month, d))] ??
                            0,
                      ),
                      maxLines: 1,
                      style: EcTypography.helper,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------- patient search

/// Patient picker: type to search the directory (masked contact details).
class PatientPicker extends ConsumerStatefulWidget {
  const PatientPicker({required this.onPicked, this.selected, super.key});

  final void Function(Json patient) onPicked;
  final Json? selected;

  @override
  ConsumerState<PatientPicker> createState() => _PatientPickerState();
}

class _PatientPickerState extends ConsumerState<PatientPicker> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final results = _q.length < 2
        ? null
        : ref.watch(
            listProvider(
              Query('/patients', {'q': _q, 'limit': '8', 'status': 'active'}),
            ),
          );
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.selected != null)
          EcInlineMessage(
            tone: EcStatusTone.success,
            message: l.apptPickerSelected(
              '${widget.selected!['fullName']}',
              context.ltr(widget.selected!['mrn']),
            ),
          ),
        SizedBox(
          width: 360,
          child: EcTextField(
            label: widget.selected == null
                ? l.apptFindPatient
                : l.apptChangePatient,
            maxLength: 60,
            onChanged: (v) => setState(() => _q = v.trim()),
          ),
        ),
        if (results != null)
          results.when(
            loading: () => Padding(
              padding: const EdgeInsets.all(EcSpacing.sm),
              child: Text(l.apptSearching),
            ),
            error: (e, _) =>
                Text(e is ApiFailure ? e.displayMessage : l.apptSearchFailed),
            data: (rows) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (rows.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: EcSpacing.sm),
                    child: Row(
                      children: [
                        Text(l.apptNoPatientFound),
                        const SizedBox(width: EcSpacing.xs),
                        if (can(ref, ClinicPermission.patientsCreate))
                          TextButton(
                            onPressed: () => context.go('/clinic/patients/new'),
                            child: Text(l.apptRegisterNewPatient),
                          ),
                      ],
                    ),
                  ),
                for (final p in rows)
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text('${p['fullName']} · ${context.ltr(p['mrn'])}'),
                    subtitle: Text(
                      [
                        if (p['dateOfBirth'] != null)
                          RegionalDisplay.shortDate(p['dateOfBirth']),
                        if (p['maskedPhone'] != null)
                          context.ltr(p['maskedPhone']),
                      ].join(' · '),
                    ),
                    onTap: () {
                      widget.onPicked(p);
                      setState(() => _q = '');
                    },
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

// ------------------------------------------------------------------ booking

class BookAppointmentPage extends ConsumerStatefulWidget {
  const BookAppointmentPage({
    this.walkIn = false,
    this.initial = const {},
    super.key,
  });

  final bool walkIn;
  final Map<String, String> initial;

  @override
  ConsumerState<BookAppointmentPage> createState() => _BookState();
}

class _BookState extends ConsumerState<BookAppointmentPage> {
  Json? _patient;
  String? _branch;
  String? _doctor;
  String? _type;
  final _date = TextEditingController();
  String? _slot;
  String? _error;
  bool _busy = false;
  String _key = newIdempotencyKey();

  /// True once a date came from the link or the user typed one: the form then
  /// never moves it. Until then it shows today in the branch's time zone
  /// (it used to default to tomorrow, even with free times left today), and
  /// tomorrow only when today has no free time left.
  late bool _dateChosen = widget.initial['date'] != null;
  bool _settingDate = false;
  String? _dateNote;

  void _setDate(String d) {
    _settingDate = true;
    _date.text = d;
    _settingDate = false;
  }

  /// The selected branch's time zone (else the clinic's).
  String? _zone(List<Json> branches) {
    for (final b in branches) {
      if (b['branchId'] == _branch) return b['timezone'] as String?;
    }
    return null;
  }

  /// No free time left today: show tomorrow instead (once, never over a
  /// date the user chose).
  void _maybeTomorrow(String today, Json slotsResponse) {
    if (_dateChosen || widget.walkIn || _date.text.trim() != today) return;
    final slots = (slotsResponse['slots'] as List?) ?? const [];
    if (slots.isNotEmpty) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _dateChosen || _date.text.trim() != today) return;
      setState(() {
        _setDate(isoDate(DateTime.parse(today).add(const Duration(days: 1))));
        _dateNote = context.l10n.apptNoFreeTimesToday;
      });
    });
  }

  @override
  void initState() {
    super.initState();
    _branch = widget.initial['branchId'];
    _doctor = widget.initial['doctorId'];
    _slot = widget.initial['time'];
    _date.text = widget.initial['date'] ?? RegionalDisplay.today();
    _date.addListener(() {
      if (_settingDate) {
        // set by the form itself (it may be building): no rebuild needed
        _slot = null;
        _key = newIdempotencyKey();
        return;
      }
      setState(() {
        _dateChosen = true;
        _dateNote = null;
        _slot = null;
        _key = newIdempotencyKey();
      });
    });
    final pid = widget.initial['patientId'];
    if (pid != null) {
      ref.read(controlPlaneRepositoryProvider).getMap('/patients/$pid').then((
        p,
      ) {
        if (mounted) setState(() => _patient = p);
      });
    }
  }

  @override
  void dispose() {
    _date.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    final repo = ref.read(controlPlaneRepositoryProvider);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final body = <String, Object?>{
        'patientId': _patient!['patientId'],
        'doctorId': _doctor,
        'branchId': _branch,
        'typeId': _type,
        if (!widget.walkIn) ...{'date': _date.text.trim(), 'startTime': _slot},
      };
      final a = await repo.sendMap(
        'POST',
        widget.walkIn ? '/appointments/walk-in' : '/appointments',
        body,
        {'Idempotency-Key': _key},
      );
      if (!mounted) return;
      setState(() => _busy = false);
      ref
        ..invalidate(listProvider)
        ..invalidate(rangeProvider);
      if (widget.walkIn) {
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(context.l10n.apptWalkInAdded),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(context.l10n.apptTokenLabel),
                Text(
                  context.ltr(a['tokenDisplay']),
                  key: const Key('walk-in-token'),
                  style: EcTypography.pageTitle,
                ),
                Text(
                  context.l10n.apptSeenAround(
                    RegionalDisplay.clock(a['startTime']),
                    '${a['doctorName']}',
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(context.l10n.actionDone),
              ),
            ],
          ),
        );
        if (mounted) context.go('/clinic/queue');
      } else {
        context.go('/clinic/appointments/${a['appointmentId']}');
      }
    } on ApiFailure catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = failureText(e, context.l10n);
          // the slot may be gone: look again, with a fresh key
          _slot = null;
          _key = newIdempotencyKey();
        });
        ref.invalidate(slotsProvider);
      }
    }
  }

  AsyncValue<Json> _watchSlots(Query q, String today) {
    final v = ref.watch(slotsProvider(q));
    final data = v.asData?.value;
    if (data != null) _maybeTomorrow(today, data);
    return v;
  }

  /// "Create …" link shown under an empty choice, when the user may create.
  Widget? _createLink(String permission, String label, String route) =>
      can(ref, permission)
      ? Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => context.go(route),
            icon: const Icon(Icons.add, size: EcIconSizes.sm),
            label: Text(label),
          ),
        )
      : null;

  @override
  Widget build(BuildContext context) {
    // Loading and empty choices are shown, never a dropdown that silently
    // ignores clicks (an empty Material dropdown is disabled).
    final branchValue = ref.watch(branchChoicesProvider);
    final branches =
        branchValue.asData?.value
            .where((b) => b['status'] == 'active')
            .toList() ??
        const <Json>[];
    final doctorValue = _branch == null
        ? null
        : ref.watch(doctorChoicesProvider(_branch));
    final doctors = doctorValue?.asData?.value ?? const <Json>[];
    // only the types this doctor offers (all types until a doctor is chosen)
    final typeValue = ref.watch(doctorTypeChoicesProvider(_doctor));
    final types = typeValue.asData?.value ?? const <Json>[];
    if (_type != null &&
        typeValue.hasValue &&
        !types.any((t) => t['typeId'] == _type)) {
      // the chosen type is not offered by the newly chosen doctor
      _type = null;
      _slot = null;
    }
    final ready =
        _patient != null && _branch != null && _doctor != null && _type != null;
    final dateOk = RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(_date.text.trim());
    final today = RegionalDisplay.today(timezone: _zone(branches));
    // until a date is chosen, follow the branch's today
    if (!_dateChosen && _dateNote == null && _date.text != today) {
      _setDate(today);
    }
    final l = context.l10n;
    final slotsQ = !widget.walkIn && ready && dateOk
        ? Query('/appointments/available-slots', {
            'branchId': _branch!,
            'doctorId': _doctor!,
            'date': _date.text.trim(),
            'typeId': _type!,
          })
        : null;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: widget.walkIn ? l.apptWalkInTitle : l.bookAppointment,
          subtitle: widget.walkIn ? l.apptWalkInSubtitle : l.apptBookSubtitle,
        ),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(bottom: EcSpacing.lg),
            child: EcInlineMessage(message: _error!),
          ),
        Section(
          title: l.apptStepPatient,
          child: PatientPicker(
            selected: _patient,
            onPicked: (p) => setState(() {
              _patient = p;
              _key = newIdempotencyKey();
            }),
          ),
        ),
        Section(
          title: l.apptStepBranchDoctorType,
          child: Wrap(
            spacing: EcSpacing.lg,
            runSpacing: EcSpacing.md,
            children: [
              SizedBox(
                width: 260,
                child: EcDropdown<String>(
                  key: const Key('book-branch'),
                  label: l.fieldBranch,
                  items: [for (final b in branches) '${b['branchId']}'],
                  value: _branch,
                  isLoading: branchValue.isLoading && !branchValue.hasValue,
                  loadingText: l.apptLoadingBranches,
                  emptyText: branchValue.hasError
                      ? l.apptBranchesLoadFailed
                      : l.apptNoActiveBranches,
                  emptyAction: _createLink(
                    ClinicPermission.branchesCreate,
                    l.apptAddBranch,
                    '/clinic/branches/new',
                  ),
                  itemLabel: (id) =>
                      '${branches.firstWhere((b) => b['branchId'] == id)['name']}',
                  onChanged: (v) => setState(() {
                    if (v == _branch) return;
                    // the doctor and time belong to the old branch
                    _branch = v;
                    if (!_dateChosen) _dateNote = null;
                    _doctor = null;
                    _slot = null;
                    _key = newIdempotencyKey();
                  }),
                ),
              ),
              SizedBox(
                width: 280,
                child: EcDropdown<String>(
                  key: const Key('book-doctor'),
                  label: l.fieldDoctor,
                  items: [for (final d in doctors) '${d['doctorId']}'],
                  value: doctors.any((d) => d['doctorId'] == _doctor)
                      ? _doctor
                      : null,
                  disabledText: _branch == null
                      ? l.schedChooseBranchFirst
                      : null,
                  isLoading:
                      doctorValue != null &&
                      doctorValue.isLoading &&
                      !doctorValue.hasValue,
                  loadingText: l.schedLoadingDoctors,
                  emptyText: doctorValue?.hasError ?? false
                      ? l.schedDoctorsLoadFailed
                      : l.schedNoDoctorsAtBranch,
                  emptyAction: _createLink(
                    ClinicPermission.doctorsCreate,
                    l.apptAddDoctor,
                    '/clinic/doctors/new',
                  ),
                  itemLabel: (id) =>
                      '${doctors.firstWhere((d) => d['doctorId'] == id)['fullName']}',
                  onChanged: (v) => setState(() {
                    _doctor = v;
                    _slot = null;
                  }),
                ),
              ),
              SizedBox(
                width: 260,
                child: EcDropdown<String>(
                  key: const Key('book-type'),
                  label: l.apptTypeField,
                  items: [for (final t in types) '${t['typeId']}'],
                  value: types.any((t) => t['typeId'] == _type) ? _type : null,
                  isLoading: typeValue.isLoading && !typeValue.hasValue,
                  loadingText: l.apptLoadingTypes,
                  emptyText: typeValue.hasError
                      ? l.apptTypesLoadFailed
                      : l.apptNoTypesYet,
                  emptyAction: _createLink(
                    ClinicPermission.appointmentTypesManage,
                    l.apptCreateType,
                    '/clinic/appointment-types',
                  ),
                  itemLabel: (id) {
                    final type = types.firstWhere((x) => x['typeId'] == id);
                    return l.apptTypeWithDuration(
                      '${type['name']}',
                      type['durationMinutes'] ?? '',
                    );
                  },
                  onChanged: (v) => setState(() {
                    _type = v;
                    _slot = null;
                  }),
                ),
              ),
            ],
          ),
        ),
        if (!widget.walkIn)
          Section(
            title: l.apptStepDateTime,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 280,
                  // Shown in the user's language; the value sent to the API
                  // stays an ISO date. Keyed by the date so a date the form
                  // moves itself (today is full) is shown at once.
                  child: EcDateField(
                    key: ValueKey('book-date-${_date.text}'),
                    label: l.fieldDate,
                    value: DateTime.tryParse(_date.text.trim()),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                    format: (d) => RegionalDisplay.calendarDate(isoDate(d)),
                    onChanged: (d) {
                      setState(() {
                        _dateChosen = true;
                        _dateNote = null;
                      });
                      _date.text = isoDate(d);
                    },
                  ),
                ),
                if (_dateNote != null) ...[
                  const SizedBox(height: EcSpacing.sm),
                  EcInlineMessage(
                    key: const Key('book-date-note'),
                    tone: EcStatusTone.info,
                    message: _dateNote!,
                  ),
                ],
                const SizedBox(height: EcSpacing.md),
                if (slotsQ == null)
                  Text(l.apptChooseAllToSeeTimes)
                else
                  AsyncBody(
                    value: _watchSlots(slotsQ, today),
                    onRetry: () => ref.invalidate(slotsProvider(slotsQ)),
                    builder: (d) {
                      final slots = ((d['slots'] as List?) ?? const [])
                          .cast<Map<String, Object?>>();
                      final day = (d['day'] as Map?) ?? const {};
                      if (slots.isEmpty) {
                        return EcInlineMessage(
                          tone: EcStatusTone.warning,
                          message: day['closed'] == true
                              ? '${day['reason'] ?? l.apptNotAvailableDot}'
                              : l.apptNoFreeTimesOnDate,
                        );
                      }
                      return Wrap(
                        spacing: EcSpacing.sm,
                        runSpacing: EcSpacing.sm,
                        children: [
                          for (final s in slots)
                            ChoiceChip(
                              label: Text(
                                RegionalDisplay.clock(s['startTime']),
                              ),
                              selected: _slot == s['startTime'],
                              onSelected: (_) => setState(() {
                                _slot = '${s['startTime']}';
                                _key = newIdempotencyKey();
                              }),
                            ),
                        ],
                      );
                    },
                  ),
              ],
            ),
          ),
        Section(
          title: widget.walkIn ? l.apptStepReview : l.apptStepReviewConfirm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (ready && (widget.walkIn || _slot != null))
                Text(
                  widget.walkIn
                      ? l.apptReviewWalkIn('${_patient!['fullName']}')
                      : l.apptReviewBooking(
                          '${_patient!['fullName']}',
                          RegionalDisplay.calendarDate(_date.text.trim()),
                          RegionalDisplay.clock(_slot),
                        ),
                  key: const Key('booking-review'),
                )
              else
                Text(l.apptCompleteSteps),
              const SizedBox(height: EcSpacing.md),
              // At least 240 wide, wider when the label needs it (Tamil, Hindi).
              ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 240),
                child: IntrinsicWidth(
                  child: EcPrimaryButton(
                    label: widget.walkIn
                        ? l.apptAddWalkIn
                        : l.apptConfirmBooking,
                    isLoading: _busy,
                    onPressed: ready && (widget.walkIn || _slot != null)
                        ? _confirm
                        : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------------- detail

final appointmentProvider = FutureProvider.autoDispose.family<Json, String>(
  (ref, id) =>
      ref.watch(controlPlaneRepositoryProvider).getMap('/appointments/$id'),
  retry: (_, _) => null,
);

class AppointmentDetailPage extends ConsumerWidget {
  const AppointmentDetailPage({required this.appointmentId, super.key});

  final String appointmentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(appointmentProvider(appointmentId));
    void reload() {
      ref.invalidate(appointmentProvider(appointmentId));
      ref
        ..invalidate(listProvider)
        ..invalidate(rangeProvider);
    }

    final repo = ref.read(controlPlaneRepositoryProvider);
    return AsyncBody(
      value: value,
      onRetry: reload,
      builder: (a) {
        final status = '${a['status']}';
        final l = context.l10n;
        Future<void> act(String path, String done, {Json? body}) => runAction(
          context,
          action: () =>
              repo.sendMap('POST', '/appointments/$appointmentId/$path', body),
          success: done,
          after: reload,
        );
        Future<void> cancel() async {
          final reason = await askReason(
            context,
            title: l.apptCancelTitle,
            message: status == 'checked_in'
                ? l.apptCancelCheckedInMessage
                : l.apptCancelMessage,
            confirmLabel: l.apptCancelAction,
          );
          if (reason == null || !context.mounted) return;
          await act('cancel', l.apptCancelled, body: {'reason': reason});
        }

        final history = ((a['history'] as List?) ?? const [])
            .cast<Map<String, Object?>>();
        return ListView(
          padding: const EdgeInsets.all(EcSpacing.lg),
          children: [
            PageHeader(
              title: '${a['patientName']}',
              subtitle: '${context.ltr(a['reference'])} · ${_when(context, a)}',
              actions: [
                apptStatus(status),
                if (status != 'cancelled' &&
                    status != 'no_show' &&
                    can(ref, ClinicPermission.billingCreate))
                  EcSecondaryButton(
                    label: l.apptCreateInvoice,
                    compact: true,
                    onPressed: () => context.go(
                      '/clinic/billing/invoices/new?appointmentId=${a['appointmentId']}'
                      '&patientId=${a['patientId']}'
                      '&patientName=${Uri.encodeQueryComponent('${a['patientName']}')}'
                      '&patientMrn=${a['patientMrn'] ?? ''}'
                      '&branchId=${a['branchId']}',
                    ),
                  ),
                if (status == 'pending' &&
                    can(ref, ClinicPermission.appointmentsManage))
                  EcPrimaryButton(
                    label: l.confirm,
                    compact: true,
                    onPressed: () => act('confirm', l.apptConfirmed),
                  ),
                if (status == 'confirmed' &&
                    can(ref, ClinicPermission.appointmentsCheckIn))
                  EcPrimaryButton(
                    label: l.apptCheckIn,
                    compact: true,
                    onPressed: () => act('check-in', l.apptCheckedIn),
                  ),
                if ((status == 'confirmed' || status == 'pending') &&
                    can(ref, ClinicPermission.appointmentsManage))
                  EcSecondaryButton(
                    label: l.apptReschedule,
                    compact: true,
                    onPressed: () async {
                      final r = await showDialog<Map<String, Object?>>(
                        context: context,
                        builder: (context) => _RescheduleDialog(appointment: a),
                      );
                      if (r == null || !context.mounted) return;
                      try {
                        final n = await repo.sendMap(
                          'POST',
                          '/appointments/$appointmentId/reschedule',
                          r,
                        );
                        ref
                          ..invalidate(listProvider)
                          ..invalidate(rangeProvider);
                        if (context.mounted) {
                          context.go(
                            '/clinic/appointments/${n['appointmentId']}',
                          );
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
                    },
                  ),
                if (const {'pending', 'confirmed'}.contains(status) &&
                        can(ref, ClinicPermission.appointmentsManage) ||
                    status == 'checked_in' &&
                        can(ref, ClinicPermission.appointmentsCancelCheckedIn))
                  EcSecondaryButton(
                    label: l.cancel,
                    compact: true,
                    onPressed: cancel,
                  ),
                if (status == 'confirmed' &&
                    can(ref, ClinicPermission.appointmentsManage))
                  EcSecondaryButton(
                    label: l.apptMarkNoShow,
                    compact: true,
                    onPressed: () async {
                      final ok = await showEcConfirmDialog(
                        context,
                        title: l.apptMarkNoShowTitle,
                        message: l.apptNoShowMessage,
                        confirmLabel: l.apptMarkNoShow,
                        destructive: true,
                      );
                      if (ok && context.mounted) {
                        await act('mark-no-show', l.apptMarkedNoShow);
                      }
                    },
                  ),
                if (status == 'in_progress' &&
                    can(ref, ClinicPermission.appointmentsConsult))
                  EcPrimaryButton(
                    label: l.queueActionComplete,
                    compact: true,
                    onPressed: () => act('complete', l.apptCompleted),
                  ),
                if (status == 'checked_in')
                  EcSecondaryButton(
                    label: l.queueOpenQueue,
                    compact: true,
                    onPressed: () => context.go(
                      Uri(
                        path: '/clinic/queue/doctor',
                        queryParameters: {
                          'branchId': '${a['branchId']}',
                          'doctorId': '${a['doctorId']}',
                        },
                      ).toString(),
                    ),
                  ),
              ],
            ),
            if (a['needsAttention'] == true)
              Padding(
                padding: const EdgeInsets.only(bottom: EcSpacing.lg),
                child: EcInlineMessage(
                  tone: EcStatusTone.warning,
                  message: l.apptDoctorUnavailable,
                ),
              ),
            Section(
              title: l.apptSectionAppointment,
              child: KeyValues([
                (l.apptReference, a['reference']),
                (
                  l.fieldPatient,
                  '${a['patientName']} (${context.ltr(a['patientMrn'])})',
                ),
                (l.fieldDoctor, a['doctorName']),
                (
                  l.fieldType,
                  '${a['typeName']} · ${l.minutesShort(a['durationMinutes'] ?? '')}',
                ),
                (
                  l.apptWhen,
                  '${_when(context, a)} (${context.ltr(a['timezone'])})',
                ),
                (l.apptBookedVia, appointmentSourceLabel(l, a['source'])),
                (l.apptTokenLabel, a['tokenDisplay']),
                (l.fieldNotes, a['notes']),
                if (a['cancelReason'] != null)
                  (
                    l.statusCancelled,
                    '${a['cancelReason']} (${appointmentSourceLabel(l, a['cancelSource'])})',
                  ),
                if (a['rescheduledToId'] != null)
                  (l.apptRescheduledTo, a['rescheduledToId']),
                if (a['rescheduledFromId'] != null)
                  (l.apptRescheduledFrom, a['rescheduledFromId']),
              ]),
            ),
            Section(
              title: l.apptHistory,
              child: history.isEmpty
                  ? Text(l.apptNoHistory)
                  : Column(
                      children: [
                        for (final h in history)
                          ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              Fmt.humanize(
                                '${h['action']}'.replaceAll('.', ' '),
                              ),
                            ),
                            subtitle: Text(
                              [
                                Fmt.dateTime(h['timestamp']),
                                memberRoleLabel(l, h['actorRole']),
                                if (h['reason'] != null) '${h['reason']}',
                              ].join(' · '),
                            ),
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

class _RescheduleDialog extends ConsumerStatefulWidget {
  const _RescheduleDialog({required this.appointment});

  final Json appointment;

  @override
  ConsumerState<_RescheduleDialog> createState() => _RescheduleState();
}

class _RescheduleState extends ConsumerState<_RescheduleDialog> {
  final _date = TextEditingController();
  final _reason = TextEditingController();
  String? _slot;
  late String? _type = widget.appointment['typeId'] as String?;

  @override
  void initState() {
    super.initState();
    _date.text = '${widget.appointment['localDate']}';
    _date.addListener(() => setState(() => _slot = null));
    _reason.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _date.dispose();
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.appointment;
    final typeValue = ref.watch(doctorTypeChoicesProvider('${a['doctorId']}'));
    final types = typeValue.asData?.value ?? const <Json>[];
    // a booking made before its type was limited keeps that type, but the
    // new booking must use one this doctor offers
    final typeOffered = types.any((t) => t['typeId'] == _type);
    final dateOk = RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(_date.text.trim());
    final q = dateOk && typeOffered
        ? Query('/appointments/available-slots', {
            'branchId': '${a['branchId']}',
            'doctorId': '${a['doctorId']}',
            'date': _date.text.trim(),
            'typeId': _type!,
          })
        : null;
    final l = context.l10n;
    return AlertDialog(
      title: Text(l.apptRescheduleTitle),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.apptRescheduleNow(
                  RegionalDisplay.shortDate(a['localDate']),
                  RegionalDisplay.clock(a['startTime']),
                  '${a['doctorName']}',
                ),
              ),
              const SizedBox(height: EcSpacing.md),
              EcDateField(
                key: ValueKey('reschedule-date-${_date.text}'),
                label: l.apptNewDateLabel,
                value: DateTime.tryParse(_date.text.trim()),
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
                format: (d) => RegionalDisplay.calendarDate(isoDate(d)),
                onChanged: (d) => _date.text = isoDate(d),
              ),
              const SizedBox(height: EcSpacing.md),
              EcDropdown<String>(
                key: const Key('reschedule-type'),
                label: l.apptTypeField,
                items: [for (final t in types) '${t['typeId']}'],
                value: typeOffered ? _type : null,
                isLoading: typeValue.isLoading && !typeValue.hasValue,
                loadingText: l.apptLoadingTypes,
                emptyText: typeValue.hasError
                    ? l.apptTypesLoadFailed
                    : l.apptDoctorNoTypes,
                itemLabel: (id) =>
                    '${types.firstWhere((t) => t['typeId'] == id)['name']}',
                onChanged: (v) => setState(() {
                  _type = v;
                  _slot = null;
                }),
              ),
              if (typeValue.hasValue && !typeOffered && _type != null) ...[
                const SizedBox(height: EcSpacing.sm),
                EcInlineMessage(
                  key: const Key('reschedule-type-note'),
                  tone: EcStatusTone.warning,
                  message: l.apptTypeNotOffered(
                    '${a['typeName'] ?? l.apptCurrentType}',
                    '${a['doctorName']}',
                  ),
                ),
              ],
              const SizedBox(height: EcSpacing.md),
              if (q != null)
                ref
                    .watch(slotsProvider(q))
                    .when(
                      loading: () => Text(l.apptLoadingTimes),
                      error: (e, _) => Text(
                        e is ApiFailure
                            ? e.displayMessage
                            : l.apptTimesLoadFailed,
                      ),
                      data: (d) {
                        final slots = ((d['slots'] as List?) ?? const [])
                            .cast<Map<String, Object?>>();
                        if (slots.isEmpty) {
                          return Text(l.apptNoFreeTimesOnDate);
                        }
                        return Wrap(
                          spacing: EcSpacing.sm,
                          children: [
                            for (final s in slots)
                              ChoiceChip(
                                label: Text(
                                  RegionalDisplay.clock(s['startTime']),
                                ),
                                selected: _slot == s['startTime'],
                                onSelected: (_) =>
                                    setState(() => _slot = '${s['startTime']}'),
                              ),
                          ],
                        );
                      },
                    ),
              const SizedBox(height: EcSpacing.md),
              EcTextField(
                label: l.fieldReason,
                controller: _reason,
                maxLength: 300,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.cancel),
        ),
        EcPrimaryButton(
          label: l.apptReschedule,
          compact: true,
          onPressed: _slot == null || _reason.text.trim().length < 3
              ? null
              : () => Navigator.of(context).pop({
                  'date': _date.text.trim(),
                  'startTime': _slot,
                  'reason': _reason.text.trim(),
                  if (_type != a['typeId']) 'typeId': _type,
                }),
        ),
      ],
    );
  }
}
