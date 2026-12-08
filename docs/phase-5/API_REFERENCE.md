# Phase 5 API (`/api/v1`)

Every route: token, tenant membership, entitlement (suspended/blocked → 403; read-only → no writes; plan must include `appointments`), permission, branch scope; strict bodies; 404 for out-of-scope resources; audited writes; rate-limited writes.

| Route | Permission |
|---|---|
| GET/POST `/doctors/{id}/availability`; PATCH/DELETE `…/{scheduleId}` | availability.view / manage / manage_own |
| GET/POST `/doctors/{id}/schedule-exceptions`; PATCH/DELETE `…/{exceptionId}` | same |
| GET/POST `/schedule-exceptions`; PATCH/DELETE `/schedule-exceptions/{id}`; GET `…/{id}/affected-appointments` | availability.view / manage | GET accepts `branchId`, `from`, `scope=branch|doctor` and `doctorId` (8 Dec 2026). `scope=branch` returns only branch-wide records (holidays, closures; stored with `doctorId: null`); `scope=doctor` needs `doctorId`; `scope=branch` with `doctorId`, an unknown scope, or `scope=doctor` without `doctorId` → 400. Without a scope a branch query returns both kinds (unchanged). DELETE on this route only cancels branch-wide records (a doctor's record → 404; use `/doctors/{id}/schedule-exceptions/{exceptionId}`) |
| GET/POST `/appointment-types`; PATCH `…/{id}`; POST `…/{id}/activate|deactivate` | appointment_types.view / manage | Body may carry `specialities[]` and `doctorIds[]` (who the type is for; both empty = every doctor; unknown doctor → 422). GET `?doctorId=` returns only the types that doctor offers (one page). Booking, walk-in, reschedule, the patient portal and `available-slots` refuse a type the doctor does not offer: 422 on `typeId`, code `not_offered_by_doctor` (8 Dec 2026) |
| GET `/appointments/available-slots` | appointments.view |
| GET `/appointments`; GET/PATCH `/appointments/{id}`; GET `…/audit-logs` | appointments.view / manage |
| POST `/appointments` and `/appointments/walk-in` (Idempotency-Key) | appointments.book |
| POST `/appointments/{id}/confirm|cancel|reschedule|mark-no-show` | appointments.manage (+cancel_checked_in for checked-in) |
| POST `/appointments/{id}/check-in` | appointments.check_in |
| POST `/appointments/{id}/start|complete` | appointments.consult (own patients for doctors) |
| GET `/patients/{id}/appointments` | appointments.view + patient in scope |
| GET `/queues/board?branchId[&date]` | queue.view | The day at a branch, doctor by doctor (added 8 Dec 2026): `doctors[]` with `counts` (total, upcoming, waiting, inConsultation, completed, noShow, cancelled), `currentToken`, `nextToken`, `appointments[]` in time order (time, patient name / MRN, type, status, token, queue status and position); `totals`, `isToday`, `truncated` (over 1000 appointments). Doctors assigned to the branch are listed even with no patients; inactive doctors only when they have appointments. No clinical data |
| GET `/front-desk/today?branchId` | appointments.view (+ appointments feature) | The clinic overview's day (added 8 Dec 2026): `branchName`, `date` and `now` (HH:mm) in the branch time zone, `checkInEarlyMinutes`, `truncated` (over 500), `appointments[]` sorted by start: id, reference, start/end, patient name and MRN, doctor, type, source, status, token, needsAttention. No phone numbers, no clinical data. Missing branchId → 400; branch out of scope → 404 |
| GET `/front-desk/week?branchId[&days=8]` | appointments.view (+ appointments feature) | Today and the next days (1–14, else 400): `days[]` {date, weekday, state open/holiday/leave/closed, booked, cancelled, doctorsWorking, slots, freeSlots, fullyBooked}; `doctorsToday[]` {doctor, specialty, state on_duty/on_leave/off_today/no_hours, reason, sessions, blocked}; `comingUp[]` (leave, holidays, special hours and fully booked days); `attention` {clashingAppointments, doctorsWithoutSchedule[]}. Day plans and free slots come from the booking engine (ADR 114) |
| GET `/queues`, `/queues/current`, `/queues/{id}`, `/queues/{id}/summary|entries|history` | queue.view |
| POST `/queues/{id}/entries` (check in an appointment), `/queues/{id}/call-next` | appointments.check_in / queue.operate |
| POST `/queue-entries/{id}/call|recall|skip|restore|cancel|no-show` | queue.operate |
| POST `/queue-entries/{id}/start|complete` | queue.consult |
| POST `/queue-entries/{id}/priority` | queue.priority |

There is no endpoint to edit audit records, tokens, statuses or reservations.
