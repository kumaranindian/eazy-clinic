import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/widgets.dart' show Locale;

import '../control_plane/data/control_plane_repository.dart' show Json;

/// Display rules of the clinic overview. Pure functions over what the backend
/// returns (`/front-desk/today`, `/front-desk/week`, invoices, payments,
/// entitlements), kept apart from the widgets so they can be unit tested.
/// Nothing here decides availability or money: the server does.

/// Appointment statuses that no longer take a doctor's time.
const Set<String> releasedStatuses = {'cancelled', 'rescheduled'};

/// Labels in [t]'s language, English when not given (pure tests).
AppLocalizations _l(AppLocalizations? t) =>
    t ?? lookupAppLocalizations(const Locale('en'));

DateTime? _day(Object? iso) => DateTime.tryParse('$iso');

/// `2026-12-11` → `11 Dec` in the user's language.
String shortDate(Object? iso) =>
    _day(iso) == null ? '—' : RegionalDisplay.dayMonth('$iso');

/// `2026-12-08` → `Tue, 8 Dec 2026` in the user's language.
String longDate(Object? iso) =>
    _day(iso) == null ? '' : RegionalDisplay.calendarDate('$iso');

/// `2026-12-08` → `Tue 8` in the user's language.
String barLabel(Object? iso) {
  final d = _day(iso);
  return d == null
      ? ''
      : '${RegionalDisplay.weekdayShort('$iso')} ${RegionalDisplay.number(d.day)}';
}

/// Greeting for the hour of day (0–23).
String greeting(int hour, {AppLocalizations? t}) {
  final l = _l(t);
  return hour < 12
      ? l.dashGoodMorning
      : hour < 17
      ? l.dashGoodAfternoon
      : l.dashGoodEvening;
}

/// First word of a display name, or empty.
String firstName(String? name) {
  final parts = (name ?? '').trim().split(RegExp(r'\s+'));
  return parts.isEmpty ? '' : parts.first;
}

int _minutes(Object? hm) {
  final p = '$hm'.split(':');
  if (p.length != 2) return -1;
  return (int.tryParse(p[0]) ?? 0) * 60 + (int.tryParse(p[1]) ?? 0);
}

String _hm(int minutes) {
  final m = minutes < 0 ? 0 : minutes;
  return '${(m ~/ 60).toString().padLeft(2, '0')}:'
      '${(m % 60).toString().padLeft(2, '0')}';
}

/// `[{from: 17:00, to: 20:00}]` → `17:00–20:00`.
String spans(Object? raw, {AppLocalizations? t}) => [
  for (final s in (raw as List?) ?? const [])
    RegionalDisplay.clockRange((s as Map)['from'], s['to']),
].join(_l(t).listSeparator);

// ------------------------------------------------------------------- KPIs

/// The four numbers at the top of the overview, from today's appointments.
class TodayKpis {
  const TodayKpis({
    required this.total,
    required this.booked,
    required this.walkIns,
    required this.cancelled,
    this.next,
    this.latestWalkIn,
  });

  /// Appointments still on the day (not cancelled or rescheduled).
  final int total;
  final int booked;
  final int walkIns;
  final int cancelled;

  /// The next patient still to arrive, from [now] on.
  final Json? next;

  /// The walk-in with the latest time.
  final Json? latestWalkIn;
}

TodayKpis todayKpis(List<Json> appointments, {required String now}) {
  final live = [
    for (final a in appointments)
      if (!releasedStatuses.contains(a['status'])) a,
  ];
  final walkIns = [
    for (final a in live)
      if (a['source'] == 'walk_in') a,
  ]..sort((a, b) => '${a['startTime']}'.compareTo('${b['startTime']}'));
  const waiting = {'pending', 'confirmed'};
  final upcoming = [
    for (final a in live)
      if (waiting.contains(a['status']) &&
          _minutes(a['startTime']) >= _minutes(now))
        a,
  ]..sort((a, b) => '${a['startTime']}'.compareTo('${b['startTime']}'));
  return TodayKpis(
    total: live.length,
    booked: live.length - walkIns.length,
    walkIns: walkIns.length,
    cancelled: appointments.where((a) => a['status'] == 'cancelled').length,
    next: upcoming.isEmpty ? null : upcoming.first,
    latestWalkIn: walkIns.isEmpty ? null : walkIns.last,
  );
}

/// Sum of completed payments (minor units).
int collected(List<Json> payments) => payments
    .where((p) => p['status'] == null || p['status'] == 'completed')
    .fold(0, (sum, p) => sum + ((p['amount'] as num?)?.toInt() ?? 0));

/// `3` → `3`, a full page → `100+`.
String countLabel(int n, {int page = 100}) => n >= page ? '$page+' : '$n';

/// `1 invoice` / `2 invoices` (English only; screens use ICU plurals).
String plural(int n, String one, [String? many]) =>
    '$n ${n == 1 ? one : (many ?? '${one}s')}';

// ------------------------------------------------------------ schedule rows

/// What a schedule row's chip says, and its tone.
class RowStatus {
  const RowStatus(this.label, this.tone, {this.muted = false});
  final String label;
  final EcStatusTone tone;

  /// Greyed out and struck through (cancelled).
  final bool muted;
}

/// Chip of one of today's appointments. Before the check-in window opens
/// ([checkInEarly] minutes before the start, as the backend enforces) a
/// confirmed booking shows when check-in opens.
RowStatus scheduleStatus(
  Json a, {
  required String now,
  required int checkInEarly,
  AppLocalizations? t,
}) {
  final l = _l(t);
  final status = '${a['status']}';
  final walkIn = a['source'] == 'walk_in';
  switch (status) {
    case 'cancelled' || 'rescheduled':
      return RowStatus(
        status == 'cancelled' ? l.statusCancelled : l.statusRescheduled,
        EcStatusTone.neutral,
        muted: true,
      );
    case 'no_show':
      return RowStatus(l.dashNoShow, EcStatusTone.neutral);
    case 'completed':
      return RowStatus(l.statusCompleted, EcStatusTone.success);
    case 'in_progress':
      return RowStatus(l.statusInConsultation, EcStatusTone.info);
  }
  if (walkIn) return RowStatus(l.dashWalkIn, EcStatusTone.error);
  if (status == 'checked_in') {
    return RowStatus(l.statusCheckedIn, EcStatusTone.success);
  }
  if (status == 'pending') {
    return RowStatus(l.statusPending, EcStatusTone.warning);
  }
  final opens = _minutes(a['startTime']) - checkInEarly;
  if (_minutes(now) < opens) {
    return RowStatus(
      l.dashCheckInAt(RegionalDisplay.clock(_hm(opens))),
      EcStatusTone.info,
    );
  }
  return RowStatus(l.statusConfirmed, EcStatusTone.info);
}

/// Grey line under the patient's name: type · doctor, or the walk-in token.
String scheduleDetail(Json a, {AppLocalizations? t}) {
  final l = _l(t);
  final status = '${a['status']}';
  if (status == 'cancelled') {
    return [l.statusCancelled, a['typeName']].whereType<String>().join(' · ');
  }
  return [
    a['typeName'],
    if (a['source'] == 'walk_in' && a['tokenDisplay'] != null)
      l.dashWalkInToken('${a['tokenDisplay']}')
    else
      a['doctorName'],
  ].whereType<String>().join(' · ');
}

// ------------------------------------------------------------ doctors today

RowStatus doctorStatus(Json d, {AppLocalizations? t}) {
  final l = _l(t);
  return switch ('${d['state']}') {
    'on_duty' => RowStatus(l.dashOnDuty, EcStatusTone.success),
    'on_leave' => RowStatus(l.dashOnLeave, EcStatusTone.warning),
    'no_hours' => RowStatus(l.dashNoHoursSet, EcStatusTone.neutral),
    _ => RowStatus(l.dashOffToday, EcStatusTone.neutral),
  };
}

/// `Paediatrics · 17:00–20:00 · away 18:00–18:30`.
String doctorDetail(Json d, {AppLocalizations? t}) {
  final l = _l(t);
  final hours = spans(d['sessions'], t: l);
  final away = spans(d['blocked'], t: l);
  final reason = d['state'] == 'off_today' && d['reason'] != null
      ? l.dashClosureKind('${d['reason']}')
      : null;
  return [
    d['specialty'],
    if (hours.isNotEmpty) hours,
    if (away.isNotEmpty) l.dashAway(away),
    ?reason,
  ].whereType<String>().where((s) => s.isNotEmpty).join(' · ');
}

// --------------------------------------------------------------- coming up

/// One line of the "Coming up" card: (date label, text).
(String, String) comingUpLine(Json e, {AppLocalizations? t}) {
  final l = _l(t);
  final type = '${e['type']}';
  final name = (e['doctorName'] as String?) ?? l.dashADoctor;
  final from = e['fromTime'];
  final to = e['toTime'];
  final partial = e['fullDay'] != true && from != null && to != null;
  final multiDay = e['endDate'] != null && '${e['endDate']}' != '${e['date']}';
  // "Dr. Arun on leave" → "… 09:00–11:00" → "… until 16 Dec".
  String timed(String text) {
    final withTime = partial
        ? l.dashWithTime(
            text,
            RegionalDisplay.clock(from),
            RegionalDisplay.clock(to),
          )
        : text;
    return multiDay ? l.dashUntil(withTime, shortDate(e['endDate'])) : withTime;
  }

  String booked(String text) =>
      e['fullyBooked'] == true ? l.dashFullyBookedSuffix(text) : text;
  final text = switch (type) {
    'doctor_leave' ||
    'personal_leave' ||
    'sick_leave' => timed(l.dashDoctorOnLeave(name, type)),
    'emergency_unavailability' when e['doctorId'] != null => timed(
      l.dashDoctorUnavailable(name),
    ),
    'clinic_holiday' ||
    'branch_closure' ||
    'emergency_unavailability' => timed(l.dashClosureKind(type)),
    'special_working_day' => booked(
      l.dashSpecialHours(name, spans(e['sessions'], t: l)),
    ),
    'schedule_modification' => booked(
      l.dashChangedHours(name, spans(e['sessions'], t: l)),
    ),
    'fully_booked' => l.dashFullyBooked,
    _ => statusLabel(l, type),
  };
  return (shortDate(e['date']), text);
}

// ------------------------------------------------------------- week chart

/// One bar of "Bookings this week".
class WeekBar {
  const WeekBar({
    required this.date,
    required this.label,
    required this.count,
    required this.fraction,
    required this.isToday,
    required this.fullyBooked,
    this.closedLabel,
  });

  final String date;

  /// `Tue 8`.
  final String label;

  /// Appointments still on the day.
  final int count;

  /// Bar height, 0–1 of the busiest day.
  final double fraction;
  final bool isToday;
  final bool fullyBooked;

  /// `Holiday`, `Closed` or `Leave` when nobody can be booked: drawn as a
  /// baseline with this label instead of a bar.
  final String? closedLabel;
}

List<WeekBar> weekBars(
  List<Json> days, {
  required String today,
  AppLocalizations? t,
}) {
  final l = _l(t);
  final most = days.fold<int>(
    0,
    (m, d) => d['state'] == 'open' && (d['booked'] as int? ?? 0) > m
        ? d['booked']! as int
        : m,
  );
  return [
    for (final d in days)
      WeekBar(
        date: '${d['date']}',
        label: barLabel(d['date']),
        count: d['booked'] as int? ?? 0,
        fraction: most == 0 || d['state'] != 'open'
            ? 0
            : (d['booked'] as int? ?? 0) / most,
        isToday: d['date'] == today,
        fullyBooked: d['fullyBooked'] == true,
        closedLabel: switch ('${d['state']}') {
          'holiday' => l.dashHoliday,
          'leave' => l.dashLeaveDay,
          'closed' => l.dashClosed,
          _ => null,
        },
      ),
  ];
}

// ---------------------------------------------------------- needs attention

/// One row of the "Needs attention" strip.
class AttentionRow {
  const AttentionRow(this.id, this.title, this.text, this.action, this.route);
  final String id;
  final String title;
  final String text;
  final String action;
  final String route;
}

/// Rows that apply, in a stable order. A count that is unknown (still
/// loading, failed or not permitted) is null and adds no row.
List<AttentionRow> attentionRows({
  required Set<String> permissions,
  String? verificationStatus,
  int? doctorsWithoutSchedule,
  int? clashes,
  int? drafts,
  AppLocalizations? t,
}) {
  final l = _l(t);
  return [
    if (verificationStatus != null &&
        verificationStatus != 'verified' &&
        permissions.contains(ClinicPermission.clinicUpdate))
      AttentionRow(
        'verify',
        l.dashVerifyTitle,
        l.dashVerifyText,
        l.dashVerifyAction,
        '/clinic/profile',
      ),
    if ((doctorsWithoutSchedule ?? 0) > 0 &&
        (permissions.contains(ClinicPermission.availabilityManage) ||
            permissions.contains(ClinicPermission.availabilityManageOwn)))
      AttentionRow(
        'hours',
        l.dashHoursTitle(doctorsWithoutSchedule!),
        l.dashHoursText,
        l.dashHoursAction,
        '/clinic/availability',
      ),
    if ((clashes ?? 0) > 0 &&
        permissions.contains(ClinicPermission.appointmentsView))
      AttentionRow(
        'clashes',
        l.dashClashTitle(clashes!),
        l.dashClashText,
        l.dashReview,
        '/clinic/appointments?attention=1',
      ),
    if ((drafts ?? 0) > 0 && permissions.contains(ClinicPermission.billingView))
      AttentionRow(
        'drafts',
        drafts! >= 100
            ? l.dashDraftsTitleCapped(100)
            : l.dashDraftsTitle(drafts),
        l.dashDraftsText,
        l.actionOpen,
        '/clinic/billing/invoices?status=draft',
      ),
  ];
}

// --------------------------------------------------------------- plan usage

/// One usage row of the plan card.
class UsageRow {
  const UsageRow(this.label, this.used, this.limit, {this.id = ''});
  final String label;

  /// Stable id (`doctors`), the same in every language.
  final String id;
  final int used;

  /// Null: unlimited.
  final int? limit;

  double get fraction =>
      limit == null || limit == 0 ? 0 : (used / limit!).clamp(0, 1).toDouble();
  bool get atLimit => limit != null && used >= limit!;
}

List<UsageRow> usageRows(Json entitlements, {AppLocalizations? t}) {
  final l = _l(t);
  final usage = (entitlements['usage'] as Map?) ?? const {};
  final limits = (entitlements['limits'] as Map?) ?? const {};
  return [
    for (final (key, id, label) in [
      (LimitKey.maxDoctors, 'doctors', l.navDoctors),
      (LimitKey.maxBranches, 'branches', l.navBranches),
      (LimitKey.maxPatients, 'patients', l.navPatients),
    ])
      if (usage[key] is int)
        UsageRow(label, usage[key]! as int, limits[key] as int?, id: id),
  ];
}
