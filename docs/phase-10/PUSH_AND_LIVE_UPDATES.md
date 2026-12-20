# Push messages and live updates between the apps (ADR 118)

Status: implemented and tested on branch `feature/clinic-provisioned-login`
(12 Dec 2026). Not yet checked against live FCM on a phone.

## Why

Before this change, nothing reached the patient's or the doctor's phone:

1. No app included `firebase_messaging`, so no device ever registered a
   token. The backend's FCM sender was off (`NOTIFICATIONS_FCM_ENABLED`
   unset), so every push delivery read `configuration_required`.
2. A booking made at the front desk (`POST /appointments`) or a walk-in
   produced no notification at all (TD-89). Doctors were only told about lab
   results.
3. The patient app never re-read its data. A booking made in clinic web
   showed only after the app was closed and opened again.

## The flow

```
clinic web / doctor app / patient app
        │  REST call (authenticated, authorized as before)
        ▼
backend route ──► business change committed (never undone by notifications)
        │
        ▼
NotificationHub.emit (durable event, idempotent dedupe key)
        │  recipients from trusted records only:
        │   • the patient account linked to the clinic's patient record
        │   • the appointment's doctor (active member with that doctorId),
        │     never the person who made the change (`actorUid`)
        ▼
deliveries: in_app (inbox entry)  +  push (FCM)  [+ email/SMS when configured]
        │                               │
        │                               ▼
        │                 FCM HTTP v1 → Android notification bar
        │                 (channel `eazyclinic_updates`, high priority)
        ▼                               │
app inbox (/patient/notifications,      │ data: type, clinicId, resourceType,
           /notifications)              │       resourceId, deliveryId
                                        ▼
                          phone: app closed / in background → FCM shows it
                                 app open → shown with a local notification
                                            and the screen re-reads its data
                                 tap → app opens the related screen
```

The in-app entry and the push message come from the same event. Push is a
convenience on top of the inbox: if a phone has notifications turned off, the
inbox still has everything.

## Who is told what

| Event (category) | Made by | Patient is told | Appointment's doctor is told |
|---|---|---|---|
| `appointment_booked` | front desk (`POST /appointments`) | "Appointment booked" | "New appointment" |
| `appointment_booked` | patient app | "Appointment requested" | "New appointment" |
| `appointment_confirmed` | front desk | "Appointment confirmed" | no (they already know of the booking) |
| `appointment_rescheduled` | front desk or patient app | "Appointment changed" / "Appointment rescheduled" | "Appointment moved" |
| `appointment_cancelled` | front desk or patient app | "Appointment cancelled" | "Appointment cancelled" |
| `token_generated` | check-in at the desk, walk-in, or patient-app check-in | "You are checked in" | "Patient checked in" |
| `doctor_calling` | queue call / recall | "Your turn" | no (the doctor made the call) |
| results, prescriptions, bills, reminders | unchanged (Phase 8 / 10) | as before | lab results as before |

Every text is generic. It never contains a name, diagnosis, medicine or
amount, because it shows on lock screens. The app loads the details after the
tap, through the API, with the user's own access checks. A doctor who makes a
change themselves is not told about it.

## In the apps (`packages/app_push`)

Shared by the patient and doctor apps; clinic web does not use it.

* `FirebasePushPlatform`: FCM token, permission request (Android 13+ asks
  once, after sign-in), the `eazyclinic_updates` channel, local notifications
  for messages that arrive while the app is open, and taps (including the tap
  that started the app).
* `PushController`: `enable()` after sign-in registers this install
  (`/patient/devices` or `/notifications/devices`), and re-registers when FCM
  issues a new token. `disable()` runs through app_core's
  `beforeSignOutProvider` on every sign-out: it unregisters the phone while the
  session still works and deletes the FCM token, so the next person to sign in
  on a shared phone never sees the previous person's messages. Failures never
  block anything.
* `LiveUpdates` (around the signed-in screens): re-reads what is on screen when
  a push arrives while the app is open and when the app comes back to the
  foreground (at most once every 5 s), and opens the screen a tapped
  notification points to. Pull-to-refresh is on every page of both apps.

The install id is a random value kept in shared preferences. It is not a
hardware id and identifies neither the phone nor the person.

Each app keeps its push wiring in one function (`patientPushOverrides`,
`doctorPushOverrides`) that both `main.dart` and the widget tests use, so the
tests exercise the real wiring.

Android set-up (both apps): `POST_NOTIFICATIONS` permission, FCM default
channel, icon (`ic_stat_eazyclinic`, white cross) and colour (brand navy) in
the manifest; core-library desugaring and Gson keep rules
(`proguard-rules.pro`) for `flutter_local_notifications`. Firebase is
initialised from the build's `--dart-define` values as before; no
`google-services.json` is needed in the build.

The doctor workspace on the web has no push. It refreshes when the tab comes
back to the foreground and with pull-to-refresh.

## Configuration per environment

| Setting | Where | Dev (12 Dec 2026) |
|---|---|---|
| FCM API (`fcm.googleapis.com`) | Google Cloud project | enabled |
| `roles/firebasecloudmessaging.admin` on the backend service account | IAM | granted |
| `NOTIFICATIONS_FCM_ENABLED=true` | Cloud Run env | **not yet set** (needs a deploy) |
| Android apps registered in Firebase | Firebase console | done (doctor, patient) |

Until `NOTIFICATIONS_FCM_ENABLED=true` is set, phones register but push
deliveries are recorded as `configuration_required`; the in-app inbox works.

## Known limits

* Reminders (24 h / 2 h before an appointment) are created by the worker
  timer in the backend process. On Cloud Run the CPU is only allocated during
  requests, so the timer is not reliable there; it needs Cloud Scheduler
  calling a worker endpoint (TD-143). Events caused by a request (bookings,
  changes, check-ins) are processed inline and are not affected.
* A doctor who works at several clinics: a tap opens the screen of the clinic
  currently selected in the app.
* FCM gives no delivery receipt; push deliveries end at `sent` (TD-91).
* Android only; there is no iOS app.

## Tests

* Backend `test/features/notifications/app_notification_flow_test.dart`:
  front-desk booking reaches both phones with the resource ids, replayed
  requests notify nobody twice, cancel and walk-in, patient-app booking and
  cancel tell the doctor, the actor is never told, the FCM payload names the
  channel.
* `packages/app_push`: controller (permission, token, refresh, sign-out,
  failures, web) and `LiveUpdates` (push refresh, resume refresh, taps,
  launch tap).
* Patient and doctor apps: registration and unregistration through the real
  wiring, a push refreshes the screen, a tap opens the right screen.
* app_core: the before-sign-out hook runs first and never blocks signing out.
