# Master Architecture

Normative requirements are in `CLAUDE.md`. This document records how they are realised.

## 1. System context

```
 Clinic Web (Flutter Web) ─┐
 Doctor Workspace (Web/Android) ─┼──HTTPS /api/v1──► Shelf backend (Dart) ──Admin SDK──► Firestore / Storage / Auth / FCM
 Patient App (Android) ────┘                                   │
                                                                └──► Razorpay (verify signatures + webhooks)
```

- All three clients use the **same** API, rules and data model.
- Clients authenticate with Firebase Authentication (ID token) and send it as
  `Authorization: Bearer`. The backend verifies it on every protected request.
- Clients **never** access Firestore or Storage directly for protected data (rules are deny-all).
- Only the backend holds privileged credentials (Firebase Admin, Razorpay secret).

## 2. Layers

| Layer | Responsibility |
|---|---|
| Flutter presentation | Widgets, layout, form UX. No business rules, no tenant logic. |
| Flutter domain/data | Riverpod providers/notifiers, API client (Dio, Phase 1), mapping DTOs. |
| API contracts | Envelope, error codes, pagination, header names (shared package). |
| Backend routes | HTTP concerns: routing, parsing, validation, response shape. |
| Backend services (modules) | Business rules, authorization policy calls, transactions. |
| Backend repositories | Firestore access behind interfaces (testable with fakes). |

## 3. Request pipeline (backend, implemented)

Phase 1: authentication is applied per route group via `AuthModule.protect()` (token verification → account gate); public routes such as `/health` stay open. See `docs/authentication/`.

`request id → CORS → security headers → request logging → error handler → router`

Phase 1 inserts **authentication** and **tenant-context resolution** middleware
before the router, then per-route **authorization policies**.

## 4. Environments

dev / staging / production, each with its own Firebase project, data and
credentials. See `deployment/ENVIRONMENT_STRATEGY.md`.

## 5. Architecture decision records

| ADR | Decision | Reason | Status |
|---|---|---|---|
| 001 | Monorepo with `apps/ backend/ packages/` and path dependencies | One repo for three apps + backend; shared contracts without publishing | Accepted |
| 002 | Pure-Dart shared packages (`api_contracts`, `validation`, `utilities`, `common_models`) usable by backend and Flutter | No logic duplication (CLAUDE.md §2) | Accepted |
| 003 | `design_system` is a Flutter package bundling Inter and brand assets; tokens are `const` Dart, theme built from tokens; no third-party font/UI package | Offline-safe fonts, no extra dependency | Accepted |
| 004 | Riverpod 3.x + GoRouter 17 | Mandated by CLAUDE.md; latest resolvable versions | Accepted |
| 005 | Cursor-based pagination; single response envelope; machine-readable error codes | Fits Firestore, consistent clients | Accepted |
| 006 | Tenant data as **subcollections under `tenants/{tenantId}`**; global `patient_accounts`; membership lookup via collection-group query on `members` | Strong isolation, simple per-tenant export/deletion | Accepted (documented, not built) |
| 007 | Firestore/Storage rules deny all client access; backend is the only data path | Never trust the client; one authorization point | Accepted |
| 008 | Client config via `--dart-define-from-file`; backend via env vars; both validated at startup, fail-fast | No silent wrong-environment | Implemented |
| 009 | Phase 0 adds **no** Firebase packages | Admin-SDK-on-Dart choice unresolved (TD-01) | Superseded by 012 |
| 010 | Light theme, red primary actions / navy structure; red active-state accents on mobile nav allowed; red full-width headers not used | CLAUDE.md §11 vs mockup (see UI analysis §11) | Accepted |
| 011 | Query strings are excluded from request logs; log fields pass a redaction filter | Patient search may carry PII (CLAUDE.md §19.16) | Implemented |
| 012 | Backend verifies Firebase ID tokens itself (RS256 + Google certs via `dart_jsonwebtoken`) and uses Identity Toolkit/Firestore REST via `googleapis_auth` ADC; no unofficial Admin SDK | No official Dart Admin SDK exists (TD-01) | Implemented |
| 013 | Shared Flutter package `packages/app_core` for authentication, session and API client | No duplicated auth logic across apps | Implemented |
| 014 | `platform_users/{uid}` is the identity record of every account; `platformRole` is server-assigned | One trusted record per Firebase user | Implemented |
| 015 | `POST /auth/profile/initialize` creates the profile from the verified token; client SDK does sign-in/up/reset/out | Backend must hold a trusted profile before protected calls | Implemented |
| 016 | Revocation checked on every request outside dev | Immediate suspension/revocation | Implemented |
| 017 | No Firebase Emulator; test doubles + generated RSA key | Emulator tooling unavailable here | Accepted |
| 018 | Clinic applications live in a top-level `clinic_applications` collection with history and internal-notes subcollections | Applicants are not members of any tenant yet; internal notes must be separable from applicant-visible data | Implemented |
| 019 | Tenant provisioning is two-phase: atomic phase A (application, tenant `provisioning`, slug, job, audit) and idempotent phase B (membership, subscription, activation); deterministic ids + create preconditions give idempotency | Firestore transactions cannot span retries/timeouts; a durable job makes recovery explicit | Implemented |
| 020 | Subscriptions copy the plan (snapshot) and plan edits create immutable versions | Historic price/limits must never be rewritten | Implemented |
| 021 | One `platform_subscriptions/{subscriptionId}` document per plan period; `tenants.subscriptionId` points to the current one (supersedes `platform_subscriptions/{tenantId}`) | Preserves history across plan changes | Implemented |
| 022 | Subscription expiry is *evaluated* from dates (no scheduler); no payments in Phase 2 | Correct without background jobs; payment gateway is a separate approved phase | Implemented |
| 023 | Entitlements are evaluated only on the backend (`evaluateAccess` + `EntitlementService`); tenant comes from server-side memberships, `X-Tenant-Id` is a selector | CLAUDE.md §4 tenant isolation | Implemented |
| 024 | Generic `DocumentStore` (Firestore REST + in-memory twin, one contract suite incl. emulator); failed REST transactions are rolled back | Queries/counts/transactions needed; emulator caught lock-leak and aggregation-ordering bugs | Implemented |
| 025 | Clinic Web admits every active account; platform/clinic/applicant screens depend on server-resolved role/memberships (UI hint only) | Applicants must reach the registration form | Implemented |
| 026 | Predefined clinic roles only; custom roles deferred | Safe default; catalog/policy ready for overrides | Implemented |
| 027 | `ClinicPermission` catalog and role matrix live in `common_models`; effective permissions computed server-side | Single source of truth | Implemented |
| 028 | Authority rules: no self-change, owner-only admin management, immutable owner (last-owner protection), owner transfer deferred | Prevent privilege escalation | Implemented |
| 029 | Branch scope = `allBranches` or `branchIds` on the membership; out-of-scope → 404; UI branch selector is a hint | CLAUDE.md §4 | Implemented |
| 030 | Subscription limits via atomic seat-slot documents (does-not-exist preconditions) | Race-free without transactions across queries | Implemented |
| 031 | Invitations store only a SHA-256 token hash; single-use transactional acceptance bound to verified e-mail; delivery not faked | Secure onboarding | Implemented (delivery blocked) |
| 032 | Logo in private object storage (`STORAGE_BUCKET`), magic-byte validated, served via authenticated endpoint | No public PHI-adjacent assets | Implemented |
| 033 | Clinic Web adds `file_selector` (official Flutter plugin) for logo selection | No equivalent in the SDK; first-party package | Implemented |
| 034 | Global patient accounts hold identity only; clinical data stays in tenant collections; `patient_clinic_links` are pointers | Prevent cross-clinic record sharing | Implemented |
| 035 | Account linking = in-person identity check + hashed single-use clinic-issued code claimed by a verified-e-mail account | Phone/e-mail similarity must never authorize | Implemented |
| 036 | Family relationships are account-level, scoped, revocable and never grant clinic-record access; dependents are verified by the clinic at linking | CLAUDE.md §7 | Implemented |
| 037 | Clinical permissions (history, allergies, medications, documents) are separate from administrative ones; admins lack them by default | Least privilege | Implemented |
| 038 | Consent is an append-only backend service; staff are never the grantor; revocation blocks new processing, evidence retained | DPDP-oriented consent | Implemented |
| 039 | Changes keep previous versions (`patient_record_revisions`); verification resets on content change; no deletion | No silent overwrite | Implemented |
| 040 | Duplicate detection is advisory (never auto-merge); merge deferred | Safety | Implemented (merge deferred) |
| 041 | Double booking is prevented by per-cell reservation documents created atomically with the appointment (not only by transaction isolation) | Hard uniqueness on any store; tested under concurrency | Implemented |
| 042 | Booking and walk-in require an `Idempotency-Key`; a body fingerprint detects misuse | Safe retries | Implemented |
| 043 | Scheduling time zones are fixed-offset only; DST zones are refused | No tz database dependency yet | Implemented (limit TD-43) |
| 044 | Reschedule creates a new appointment and marks the old `rescheduled` | History preserved | Implemented |
| 045 | Schedule exceptions never cancel appointments; they flag `needsAttention` and list the affected ones | Explicit resolution | Implemented |
| 046 | Queue = branch + doctor + date; token counter on the queue doc with uniqueness keys; polling with a version field instead of push | Integrity first; no client Firestore access | Implemented (TD-44) |
| 047 | One tenant collection `appointment_audit_logs` serves appointment history and queue history | Fewer duplicate stores | Implemented |
| 048 | Only a `doctor` whose member record has `doctorId` may author clinical records; other doctors' records answer 404; owner reads with `consultations.view_all` | Clinical accountability, no existence leaks | Implemented (TD-49) |
| 049 | Consultation lifecycle by dedicated endpoints; finalization stores version r0; amendments keep originals and add versions; finalize idempotent | Records never silently overwritten | Implemented |
| 050 | Prescriptions are versioned drafts: amend creates a replacement draft, finalizing it supersedes the original and keeps the RX number (counter + uniqueness keys) | Auditable history | Implemented |
| 051 | Catalogues ship empty; codes need a code system; templates only pre-fill; no AI or suggestions | No fabricated clinical data | Implemented (TD-50, TD-53) |
| 052 | Laboratory boundary: investigation requests with `processing: not_available`; results wait for Phase 9 | Do not imply a lab workflow | Implemented |
| 053 | Clinical audit in `clinical_audit_logs` without clinical text; reads are audited | CLAUDE.md §16 | Implemented |
| 054 | Money is integer minor units with half-up rounding; remainders go to the largest part; only the server calculates | No floating point, deterministic totals | Implemented |
| 055 | Invoice lines are a bounded embedded array (≤ 50) with a price/tax snapshot; finalized invoices are immutable and corrected by credit/debit notes (credit ≤ outstanding) | Atomic snapshot; auditable corrections | Implemented |
| 056 | Payments are recorded offline by staff; online payments exist only as a gateway interface; money-moving requests need an Idempotency-Key with a body fingerprint | No simulated success; safe retries | Implemented (TD-58) |
| 057 | Patient credit is an append-only ledger; per-source remaining is derived from it; the balance document is a derived cache written in the same transaction | Auditable, no direct balance writes | Implemented |
| 058 | A refund holds its amount while requested, approved, processing, failed or completed; completion alone moves money; refunds do not re-open an invoice debt; self-approval is off unless policy allows | No double refund; retained failures | Implemented |
| 059 | Overdue is derived at read time; reports aggregate on demand with a scan cap and a truncated flag; collections are never presented as profit | Simplicity until scale needs counters | Implemented (TD-61, TD-63) |
| 060 | Invoice, receipt, credit and debit note numbers come from counters with uniqueness keys written in the same transaction | Concurrency-safe numbering | Implemented |
| 061 | The patient app uses a thin `/patient/...` layer over the existing services; patients act through `PatientActingContext` (fixed permissions, audit label `patient`) only after account, relationship-scope and clinic-link checks | No second identity or appointment engine | Implemented |
| 062 | Every patient response is an allow-listed projection; consultation summaries need an explicit doctor release (`releasedToPatient`); drafts, notes, alerts and staff data never leave the clinic | Medical privacy | Implemented |
| 063 | Patient-app bookings start `pending` and are confirmed by the clinic; the app never sets a status; policy is checked by the backend | No false success | Implemented (TD-65) |
| 064 | One notification interface (`PortalNotifier`) with an in-app inbox, device registry and preferences; push delivery and reminders are Phase 10 | One notification system | Implemented (TD-67) |
| 065 | The app stores no clinical data on disk and queues no offline writes | No unencrypted local records | Implemented |
| 066 | A lab order embeds bounded snapshots of its test definitions; later catalogue edits never alter an existing order or its flags | Reproducible reports | Implemented |
| 067 | A doctor's catalogue request creates a lab order and a linked Phase 6 `investigation_requests` record; the free-text endpoint stays | One request store, no duplicates | Implemented |
| 068 | Reference ranges are clinic configuration with mandatory source and unit; no range or a different unit yields `not_assessed` / `unit_mismatch` | No invented medical values | Implemented |
| 069 | The order lifecycle is a transition table; each move writes history and audit in one transaction | Auditable, race-safe | Implemented |
| 070 | The verifier must differ from the person who entered or amended the result | Laboratory quality practice | Implemented (TD-75) |
| 071 | Reports are PDF bytes from an in-repo writer, versioned, in private storage, served only through authenticated endpoints | No dependency, no public link | Implemented (TD-73, TD-80) |
| 072 | External reports are labelled external and counted as clinic-reviewed only after a second person verifies | No false verification claim | Implemented (TD-76) |
| 073 | Order, sample and report numbers use counters plus uniqueness keys; sample identifiers are unique per clinic | Concurrency-safe numbering | Implemented |
| 074 | One `NotificationHub` (event outbox, recipients, templates, deliveries, adapters); existing modules reach it through `PortalNotifier` and the scheduling hook | One notification system, no duplicated logic | Implemented (TD-86) |
| 075 | An event's type is its notification category; ids are derived from dedupe keys | Idempotent replay | Implemented |
| 076 | Recipients come from clinic records only; checked again at dispatch | No client-chosen recipients | Implemented (TD-89) |
| 077 | Provider acceptance is `sent`; only the in-app inbox is `delivered`; unconfigured channels say `configuration_required` | No false delivery claims | Implemented (TD-83, TD-84, TD-91) |
| 078 | Templates: versioned, variable allow-list without clinical data, single-pass rendering, HTML escaping | Safe, reproducible messages | Implemented (TD-90) |
| 079 | Essential messages always reach the inbox; promotional ones need explicit opt-in | Consent | Implemented |
| 080 | Reminders are derived by a worker scan with window-unique dedupe keys and re-checked before sending; the worker is an in-process timer | No new scheduler dependency | Implemented (TD-85) |
| 081 | Reports are computed on demand from persisted records with documented formulas, scan caps and clinic-local dates | Honest, simple, bounded | Implemented (TD-87) |
| 082 | Exports are generated server-side within limits, stored privately, requester-only, time-limited, audited, CSV-safe | Secure downloads | Implemented (TD-88) |
| 083 | Country, timezone, phone and currency metadata come from maintained libraries (`intl`, `timezone`, `phone_numbers_parser`) behind `country_config`; only India and UAE are seeded, others are added by platform admins | No hand-maintained global catalogue | Implemented |
| 084 | Country master is a platform collection (`countries/{ISO}`) with versioned snapshots; `code`, `callingCode`, `defaultCurrency` immutable; enabling onboarding needs review evidence | Auditable, effective-dated configuration | Implemented |
| 085 | The tenant's legal country is set once by the server (application → approval, or audited migration) and has no tenant-facing write path; never inferred from phone, IP, locale or device | Country spoofing and silent drift | Implemented |
| 086 | Configuration resolution is layered (country → tenant → branch → user locale → deployment); unknown or invalid configuration fails closed; tenants without a country are "not configured", not guessed | Safe compatibility with existing tenants | Implemented (TD-97) |
| 087 | Existing tenants are classified by a read-only dry-run report and assigned one by one by a super admin; no bulk apply | Safe migration | Implemented (TD-99, TD-100) |
| 088 | Locale is presentation only: user preference never changes country, currency or stored data; instants stay UTC and render in the branch zone; money is minor units + ISO code | Clinical/legal meaning unchanged | Implemented (TD-98) |
| 089 | UI strings use Flutter `gen-l10n` (ARB, generated code committed) in `app_core`; English is the template; a missing translation falls back to English, never a key | Standard Flutter mechanism, no new i18n dependency beyond `intl`/`flutter_localizations` | Implemented |
| 090 | A user's language is a presentation preference stored on the account (`preferredLanguage`), precedence user → clinic → country → English; it never feeds authorization, tenancy, country, currency or stored values | Locale must not change legal or clinical meaning | Implemented |
| 091 | One `RegionalDisplay` formats dates/times/numbers/money from the clinic's zone, country and currency (replacing three per-app formatters); money shows a symbol only for unambiguous currencies, else the ISO code | Correctness (clinic-local time, decimals) and consistency | Implemented |
| 092 | Design-system widget texts come from an `EcTextsScope` filled by the app, so the package stays free of app localization | Package independence | Implemented |
| 093 | Language changes refresh the whole tree while preserving widget state (no key-based rebuild) | "No data loss" on locale switch | Implemented |
| 094 | Template values are stripped of bidirectional controls and isolated in RTL languages; translated templates must match English placeholders and contain no clinical variables | Bidi-injection and layout safety | Implemented (TD-104) |
| 095 | Compliance is an evidence framework, not a verdict: versioned registers per country/jurisdiction/authority; clinic evidence reviewed by platform reviewers; there is no "compliant" value anywhere | Avoid false compliance claims | Implemented (TD-109) |
| 096 | Applicability is unknown by default and is set only by a platform reviewer for registers of the clinic's own country | Safe defaults; no blanket regulator assumptions (esp. UAE) | Implemented |
| 097 | Effective status is computed on read: expired approvals and approvals of changed requirements stop counting without any job; the scan only persists and alerts | No stale badge | Implemented |
| 098 | A register update is a new version with reason, snapshot and tenant impact report; scope fields are fixed; baseline registers ship as unvalidated drafts and are capped from "ready" until counsel review is recorded | Traceability, governance | Implemented |
| 099 | Evidence files reuse the private-storage pattern (type by bytes, size cap, server-built path, authenticated download, generic names, every read audited) | Secure document access | Implemented |
| 100 | Expiry alerts go through the notification hub (`compliance_expiry`, essential, generic text, per-recipient dedupe keys) and the existing worker via `hub.tenantScans` | One event pipeline, no new scheduler | Implemented |
| 101 | Tax policies are platform-managed, effective-dated and ship **without rates**; a policy is usable only when a tax specialist's verification is recorded, and material edits void it | Never hardcode a universal rate; avoid implied tax advice | Implemented (TD-116) |
| 102 | Rates are resolved on the invoice date, frozen on the line with policy key/version/rounding, and re-checked at finalization; failure is an error, never a default | Historical integrity | Implemented |
| 103 | A write-once `issueSnapshot` (seller, customer, currency, policies, rounding, numbering, template) is stored at finalization; corrections use credit/debit notes carrying a declared tax part | Immutable invoices | Implemented (TD-123) |
| 104 | Rounding is an explicit mode (half-up default) applied to integer arithmetic; one mode per invoice | Currency precision | Implemented |
| 105 | E-invoicing is a provider-neutral interface plus a submission state machine; the only shipped provider is disabled; payloads are never stored/logged (digest only) | Keep live integrations off until approved | Implemented (TD-122) |
| 106 | Online payments sit behind a provider-neutral adapter contract; named providers are candidates only and the sole shipped adapter is a sandbox; live mode is hard-disabled by deployment switch plus per-provider approval | No unapproved providers or accidental live money | Implemented (TD-124/125) |
| 107 | A payment is recorded only from a verified provider event or inquiry, through the existing `PaymentService`; amount and currency must match; mismatches open exceptions instead of recording | Never trust client or unverified data | Implemented |
| 108 | Each webhook event is claimed once (unique document) and capture uses a per-transaction idempotency key, so duplicates and concurrent deliveries cannot duplicate money | Replay protection | Implemented |
| 109 | Secrets live only in server configuration; the database holds a credential reference; rotation keeps the previous reference valid for in-flight events until retired | Secure credential handling | Implemented |
| 110 | Settlement currency, amount, fee and FX evidence are stored apart from the transaction amount and are never computed | Do not assume invoice currency = settlement currency | Implemented |
| 111 | Device-local key-value storage uses `shared_preferences` (added to `app_core`), first for the per-account verification-email resend cooldown. It holds only non-sensitive UX state (a timestamp per uid), never tokens, clinical or personal data | One official Flutter package covers web (`localStorage`) and Android; the cooldown must survive a reload | Implemented |
| 112 | Bulk CSV import reuses each create service through a `dryRun` flag (check = same rules, no writes); the browser parses the file and sends chunks of 25-50 rows; each chunk is recorded once (`import_chunks`) and patient rows carry an idempotency key; stored results hold no imported personal data | One validation path for single and bulk creation; no request near the timeouts; retries never duplicate records or MRNs | Implemented |
| 113 | Clinic web uses one persistent frame (`EcAppLayout`: grouped side panel, header with breadcrumb / branch / account menu, footer) inside the clinic `ShellRoute`; pages swap without transition. Lists that need numbered pages use cursor pages plus an optional server-side count (`withTotal=true` → `meta.page.total`) | Professional admin layout where only the content changes; Firestore has no cheap offsets, so pages stay cursor-based and the total comes from a count aggregation | Implemented |
| 114 | The clinic overview reads two aggregate endpoints (`/front-desk/today`, `/front-desk/week`) instead of fanning out per doctor; the week uses the same pure `AvailabilityService.planFor` and `SlotService.compute` as booking, so "fully booked", leave and holiday days agree with what booking offers | One code path for availability; a bounded number of Firestore reads per page (schedules, exceptions and appointments are each one branch query) | Implemented |
| 115 | Team-member avatars are custom SVG illustrations in the design system, rendered with `flutter_svg` (the first SVG dependency; maintained in the Flutter ecosystem). One Dart script generates the whole set so it stays consistent; gender (optional on doctors and staff) only selects the variant, and anything but male/female shows the role emblem | Vector art stays sharp at every size and designers can edit it; a PNG set would need several resolutions per avatar and a raster pipeline | Implemented |
| 116 | Clinic web is fully localized through the existing `app_core` gen-l10n bundle (one ARB set, no second bundle or i18n library): page text, navigation, breadcrumbs, footer and every API status/role/sex value map to ARB keys (`statusLabel`, `memberRoleLabel`, `sexLabel`); `tool/l10n_report.dart --check` (run by `scripts/check_all.sh` and CI) fails when `ta`, `hi` or `ar` lacks an English key, has an extra or empty one, or a placeholder differs (ICU plural/select aware). Dates and clock times render through `RegionalDisplay` (`shortDate`, `dayMonth`, `monthYear`, `clock`, `clockRange`); Arabic always uses Western (Latin) digits, whatever the clinic country. Latin tokens inside translated sentences are isolated with `context.ltr` (LRI/PDI), standalone ones use `EcLtrText` | One i18n mechanism across the three apps; one digit system per screen so dates, amounts, MRNs, tokens and phone numbers never mix scripts; stored and API values stay ISO and unchanged | Implemented |
| 117 | Clinic-provisioned login: the clinic adds a doctor, staff member or patient **with an e-mail**; the backend (Identity Toolkit REST, ADR 012) creates a password-less Firebase login or finds the existing one and binds the invitation / patient grant (`tenants/{t}/patient_app_access/{patientId}`) to that uid. A login the clinic created (`accountState: new`) gets Firebase's password-reset e-mail to choose its first password and is activated automatically at its first sign-in with a verified e-mail (activation hooks in `/auth/profile/initialize` and `/auth/session`); a login that already existed (`existing`) is never changed or e-mailed and its owner must accept or decline in the app (`/me/invitations`, `/me/patient-invitations`). A one-time activation link (7 days, hash stored) is the manual fallback; its public endpoint (`/account-activation`, per-IP limited) can only set the **first** password of a clinic-created login. Patient self sign-up (`POST /patient-accounts`) is off unless `allowPatientSelfSignup` is set. Plan: `docs/authentication/CLINIC_PROVISIONED_LOGIN_PLAN.md` | Product decision D1-D4 (12 Dec 2026); the clinic is the only way in, without ever taking over someone's existing login or linking records by e-mail alone | Implemented (backend, apps); live e-mail check pending |
| 119 | Plan change requests: a clinic never changes its own plan. The owner or clinic admin (`plan.manage`, new clinic permission) sees the current plan, usage and the active plans on the clinic web **Plan** page and sends a request (`plan_change_requests`, one waiting per clinic through `tenants.planChangeRequestId` in the same transaction). A platform administrator with `platform.subscriptions.manage` approves it, which runs the existing audited `changePlan` (ADR 021), or rejects it with a reason the clinic sees; the requester gets an in-app notice. The clinic plan routes work while the *subscription* has lapsed (`subscriptionExempt`) but not while the *tenant* is suspended or closed. No payment or renewal is involved. Flow: `docs/phase-2/PLAN_CHANGE_REQUESTS.md` | Owners had no way to ask for more seats or a cheaper plan (12 Dec 2026); plans are commercial agreements without online subscription payment yet | Implemented and tested; not deployed |
| 118 | Push messages and live updates between the apps: every appointment and queue change made at the front desk (including bookings and walk-ins), and patient-app bookings, changes and check-ins, go through the one notification pipeline to the patient **and** to the appointment's doctor (never to the person who made the change; generic lock-screen text, ids only in the data). The patient and doctor apps share `packages/app_push`: FCM token registration after sign-in, unregistration and token deletion on every sign-out (app_core `beforeSignOutProvider`), the `eazyclinic_updates` Android channel, local notifications while the app is open, taps that open the related screen, and `LiveUpdates`, which re-reads the screen on a push and when the app returns to the foreground. Push stays off until `NOTIFICATIONS_FCM_ENABLED=true`. Flow: `docs/phase-10/PUSH_AND_LIVE_UPDATES.md` | Nothing reached the phones and a front-desk booking showed in the patient app only after a restart (12 Dec 2026); polling every screen would cost battery and load | Implemented and tested; live FCM check on a phone pending |
| 120 | Mobile back navigation and one admin layout. (a) Patient and doctor apps: the Android back button and back gesture are handled by one shared `AppBackHandler` (`packages/app_core`) around each signed-in shell. Order: close what is open (dialog, sheet, menu) or return to the previous page, honouring `PopScope` guards for unsaved work; otherwise go up to the page's section (`/appointments/c/a` → `/appointments`), then to Home; on Home the first press shows "Press back again to exit" and only a second press within 2 s leaves the app. Detail pages are opened with `context.openPage` (push on Android, `go` on the web so the address bar keeps every page); bottom-bar tabs and post-action redirects keep `go`. (b) Platform administration uses the clinic web layout (`EcAppLayout`): grouped side panel (Clinics, Plans & billing, Platform), breadcrumb with New / Edit / Details sub-pages, account menu and footer, sharing `features/shared/shell_kit.dart` with the clinic shell. Presentation only; no API or permission change. Predictive back (Android 14 `enableOnBackInvokedCallback`) stays off for now. | Accepted |

New decisions are appended here before implementation (CLAUDE.md §19 last paragraph).
