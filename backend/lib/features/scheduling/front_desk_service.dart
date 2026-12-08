import 'package:common_models/common_models.dart';

import '../../core/data/document_store.dart';
import '../../core/errors/api_exception.dart';
import '../clinic/common/tenant_context.dart';
import 'availability_service.dart';
import 'scheduling_support.dart';
import 'slot_service.dart';
import 'time_support.dart';

/// Most appointments the overview reads for one branch and day.
const int frontDeskDayLimit = 500;

/// Most appointments the overview reads for one branch over the week.
const int frontDeskWeekLimit = 3000;

/// Statuses that no longer take a doctor's time.
const Set<String> releasedStatuses = {'cancelled', 'rescheduled'};

/// The clinic overview (owner / front-desk dashboard) for one branch.
///
/// Read-only summaries built from the same records and rules as booking:
/// day plans come from [AvailabilityService.planFor] and free slots from
/// [SlotService.compute], so "on duty", "closed" and "fully booked" here mean
/// exactly what the booking screen offers. No clinical data: names, times,
/// types and states only; no phone numbers.
class FrontDeskService {
  FrontDeskService(this._s, this._avail, this._slots);

  final SchedulingSupport _s;
  final AvailabilityService _avail;
  final SlotService _slots;

  Future<(DocData, ClinicZone, String)> _branchDay(
    TenantContext t,
    String branchId,
  ) async {
    final branch = await _s.branch(t, branchId, mustBeActive: false);
    final zone = await _s.zoneFor(t, branch);
    return (branch, zone, zone.localDate(_s.d.now));
  }

  /// `GET /front-desk/today`: today's appointments at the branch, in time
  /// order, plus the clock and check-in window the backend enforces.
  Future<Map<String, Object?>> today(
    TenantContext t, {
    required String branchId,
  }) async {
    t.require(ClinicPermission.appointmentsView);
    _s.requireFeature(t);
    final (branch, zone, today) = await _branchDay(t, branchId);
    final settings = await _s.settings(t);
    final rows = await _s.d.store.query(
      DocQuery(
        _s.d.path(t, 'appointments'),
        filters: [
          QueryFilter('branchId', FilterOp.eq, branchId),
          QueryFilter('localDate', FilterOp.eq, today),
        ],
        limit: frontDeskDayLimit + 1,
      ),
    );
    final list = [for (final r in rows.take(frontDeskDayLimit)) _brief(r.data)]
      ..sort((a, b) => '${a['startTime']}'.compareTo('${b['startTime']}'));
    return {
      'branchId': branchId,
      'branchName': branch['name'],
      'date': today,
      'timezone': zone.name,
      'now': Hm.format(zone.localMinutes(_s.d.now)),
      'checkInEarlyMinutes': (settings['checkInEarlyMinutes'] as int?) ?? 120,
      'truncated': rows.length > frontDeskDayLimit,
      'appointments': list,
    };
  }

  static Map<String, Object?> _brief(DocData a) => {
    'appointmentId': a['appointmentId'],
    'reference': a['reference'],
    'startTime': a['startTime'],
    'endTime': a['endTime'],
    'patientId': a['patientId'],
    'patientName': a['patientName'],
    'patientMrn': a['patientMrn'],
    'doctorId': a['doctorId'],
    'doctorName': a['doctorName'],
    'typeName': a['typeName'],
    'source': a['source'],
    'status': a['status'],
    'tokenDisplay': a['tokenDisplay'],
    'needsAttention': a['needsAttention'] == true,
  };

  /// `GET /front-desk/week`: today and the next [days] - 1 days at the
  /// branch: per-day bookings and whether the day is open, closed, a holiday
  /// or a leave day, and fully booked; who works today and when; upcoming
  /// leave, holidays and special hours; what needs fixing.
  Future<Map<String, Object?>> week(
    TenantContext t, {
    required String branchId,
    int days = 8,
  }) async {
    t.require(ClinicPermission.appointmentsView);
    _s.requireFeature(t);
    if (days < 1 || days > 14) {
      throw const ApiException.badRequest('days must be 1 to 14.');
    }
    final (branch, zone, today) = await _branchDay(t, branchId);
    final last = Dates.addDays(today, days - 1);
    final store = _s.d.store;

    // doctors actively assigned to the branch
    final assignments = await store.query(
      DocQuery(
        _s.d.path(t, 'doctor_branch_assignments'),
        filters: [
          QueryFilter('branchId', FilterOp.eq, branchId),
          const QueryFilter('status', FilterOp.eq, 'active'),
        ],
        limit: 200,
      ),
    );
    final doctors = <DocData>[];
    for (final id in {for (final a in assignments) '${a.data['doctorId']}'}) {
      final d = await store.get(_s.d.path(t, 'doctors', id));
      if (d != null && d['status'] == 'active') doctors.add({...d, 'id': id});
    }
    doctors.sort(
      (a, b) => '${a['fullName']}'.toLowerCase().compareTo(
        '${b['fullName']}'.toLowerCase(),
      ),
    );

    // every schedule and exception of the branch, read once
    final schedRows = await store.query(
      DocQuery(
        _s.d.path(t, AvailabilityService.schedules),
        filters: [
          QueryFilter('branchId', FilterOp.eq, branchId),
          const QueryFilter('status', FilterOp.eq, 'active'),
        ],
        limit: 1000,
      ),
    );
    final schedulesOf = <String, List<DocData>>{};
    for (final r in schedRows) {
      schedulesOf.putIfAbsent('${r.data['doctorId']}', () => []).add(r.data);
    }
    final exRows = await _avail.branchExceptionsFrom(t, branchId, today);
    final activeEx = [
      for (final e in exRows)
        if (e['status'] == 'active' && '${e['startDate']}'.compareTo(last) <= 0)
          e,
    ];

    // bookings per day
    final appts = await store.query(
      DocQuery(
        _s.d.path(t, 'appointments'),
        filters: [
          QueryFilter('branchId', FilterOp.eq, branchId),
          QueryFilter('localDate', FilterOp.gte, today),
          QueryFilter('localDate', FilterOp.lte, last),
        ],
        limit: frontDeskWeekLimit + 1,
      ),
    );
    final booked = <String, int>{};
    final cancelled = <String, int>{};
    for (final a in appts.take(frontDeskWeekLimit)) {
      final d = '${a.data['localDate']}';
      if (releasedStatuses.contains(a.data['status'])) {
        cancelled[d] = (cancelled[d] ?? 0) + 1;
      } else {
        booked[d] = (booked[d] ?? 0) + 1;
      }
    }

    // plans per doctor and day, then free slots of every working day
    DayPlan planOf(DocData doc, String date) {
      final id = '${doc['id']}';
      return AvailabilityService.planFor(
        date,
        AvailabilityService.scheduleCovering(schedulesOf[id] ?? const [], date),
        AvailabilityService.exceptionsCovering(activeEx, id, date),
      );
    }

    final dates = [for (var i = 0; i < days; i++) Dates.addDays(today, i)];
    final plans = {
      for (final d in dates)
        d: {for (final doc in doctors) '${doc['id']}': planOf(doc, d)},
    };
    final slotTotals = <String, (int, int)>{};
    await Future.wait([
      for (final d in dates)
        for (final doc in doctors)
          if (!plans[d]!['${doc['id']}']!.closed)
            _slots
                .compute(
                  t,
                  branch: branch,
                  doctorId: '${doc['id']}',
                  date: d,
                  knownPlan: plans[d]!['${doc['id']}'],
                )
                .then((c) {
                  final (all, free) = slotTotals[d] ?? (0, 0);
                  slotTotals[d] = (
                    all + c.slots.length,
                    free + c.slots.where((s) => s.free).length,
                  );
                }),
    ]);

    String? branchClosure(String date) {
      for (final e in activeEx) {
        if (e['doctorId'] == null &&
            e['fullDay'] == true &&
            blockingExceptionTypes.contains(e['type']) &&
            '${e['startDate']}'.compareTo(date) <= 0 &&
            '${e['endDate']}'.compareTo(date) >= 0) {
          return '${e['type']}';
        }
      }
      return null;
    }

    bool doctorLeave(String date) => activeEx.any(
      (e) =>
          e['doctorId'] != null &&
          e['fullDay'] == true &&
          blockingExceptionTypes.contains(e['type']) &&
          '${e['startDate']}'.compareTo(date) <= 0 &&
          '${e['endDate']}'.compareTo(date) >= 0,
    );

    final dayRows = <Map<String, Object?>>[];
    for (final d in dates) {
      final working = plans[d]!.values.where((p) => !p.closed).length;
      final closure = branchClosure(d);
      final (all, free) = slotTotals[d] ?? (0, 0);
      final String state;
      if (working > 0) {
        state = 'open';
      } else if (closure == 'clinic_holiday') {
        state = 'holiday';
      } else if (closure == null && doctorLeave(d)) {
        state = 'leave';
      } else {
        state = 'closed';
      }
      dayRows.add({
        'date': d,
        'weekday': Dates.weekday(d),
        'state': state,
        'booked': booked[d] ?? 0,
        'cancelled': cancelled[d] ?? 0,
        'doctorsWorking': working,
        'slots': all,
        'freeSlots': free,
        'fullyBooked': state == 'open' && all > 0 && free == 0,
      });
    }

    // who works today
    final doctorsToday = <Map<String, Object?>>[];
    final unscheduled = <Map<String, Object?>>[];
    for (final doc in doctors) {
      final id = '${doc['id']}';
      final own = schedulesOf[id] ?? const <DocData>[];
      final hasSchedule = own.any((s) {
        final e = s['effectiveTo'] as String?;
        return e == null || e.compareTo(today) >= 0;
      });
      if (!hasSchedule) {
        unscheduled.add({'doctorId': id, 'fullName': doc['fullName']});
      }
      final plan = plans[today]![id]!;
      final exs = AvailabilityService.exceptionsCovering(activeEx, id, today);
      final fullDayBlock = exs.where(
        (e) =>
            e['fullDay'] == true && blockingExceptionTypes.contains(e['type']),
      );
      final String state;
      String? reason;
      if (!plan.closed) {
        state = 'on_duty';
      } else if (fullDayBlock.any((e) => e['doctorId'] != null)) {
        state = 'on_leave';
        reason =
            '${fullDayBlock.firstWhere((e) => e['doctorId'] != null)['type']}';
      } else if (fullDayBlock.isNotEmpty) {
        state = 'off_today';
        reason = '${fullDayBlock.first['type']}';
      } else if (AvailabilityService.scheduleCovering(own, today) == null) {
        state = 'no_hours';
      } else {
        state = 'off_today';
      }
      doctorsToday.add({
        'doctorId': id,
        'fullName': doc['fullName'],
        'specialty': doc['specialty'],
        'state': state,
        'reason': reason,
        'sessions': [for (final s in plan.sessions) s.toJson()],
        'blocked': [for (final s in plan.blocks) s.toJson()],
      });
    }

    // leave, holidays and special hours coming up
    final names = {
      for (final d in doctors) '${d['id']}': d['fullName'] as String?,
    };
    final fullyBooked = {
      for (final r in dayRows)
        if (r['fullyBooked'] == true) '${r['date']}',
    };
    final comingUp = <Map<String, Object?>>[];
    final noted = <String>{};
    for (final e in activeEx) {
      final start = '${e['startDate']}'.compareTo(today) < 0
          ? today
          : '${e['startDate']}';
      final doctorId = e['doctorId'] as String?;
      // a doctor no longer at the branch has nothing to show here
      if (doctorId != null && !names.containsKey(doctorId)) continue;
      final opening = openingExceptionTypes.contains(e['type']);
      if (opening) noted.add(start);
      comingUp.add({
        'exceptionId': e['exceptionId'],
        'date': start,
        'endDate': e['endDate'],
        'type': e['type'],
        'doctorId': doctorId,
        'doctorName': doctorId == null ? null : names[doctorId],
        'fullDay': e['fullDay'] == true,
        'fromTime': e['fromTime'],
        'toTime': e['toTime'],
        'sessions': opening ? e['sessions'] : null,
        'fullyBooked': opening && fullyBooked.contains(start),
      });
    }
    for (final d in fullyBooked) {
      if (noted.contains(d)) continue;
      comingUp.add({'date': d, 'type': 'fully_booked', 'fullyBooked': true});
    }
    comingUp.sort((a, b) {
      final c = '${a['date']}'.compareTo('${b['date']}');
      return c != 0 ? c : '${a['type']}'.compareTo('${b['type']}');
    });

    // future bookings that clash with leave or holidays
    final clashes = await store.count(
      DocQuery(
        _s.d.path(t, 'appointments'),
        filters: [
          QueryFilter('branchId', FilterOp.eq, branchId),
          const QueryFilter('needsAttention', FilterOp.eq, true),
          QueryFilter('localDate', FilterOp.gte, today),
        ],
      ),
    );

    return {
      'branchId': branchId,
      'branchName': branch['name'],
      'timezone': zone.name,
      'today': today,
      'from': today,
      'to': last,
      'truncated': appts.length > frontDeskWeekLimit,
      'days': dayRows,
      'doctorsToday': doctorsToday,
      'comingUp': comingUp,
      'attention': {
        'clashingAppointments': clashes,
        'doctorsWithoutSchedule': unscheduled,
      },
    };
  }
}
