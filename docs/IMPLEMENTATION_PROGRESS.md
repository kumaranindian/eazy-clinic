# Implementation Progress

Legend: **Implemented** = code exists and was verified · **Documented** = design written, no code · **Planned** · **Not implemented** · **Blocked**

## Phase 0: Foundation (branch `feature/phase-0-foundation`)

| Item | Status | Evidence |
|---|---|---|
| Repository inspected, assessment written | Implemented | `docs/REPOSITORY_ASSESSMENT.md` |
| Official logo integrated (original preserved, app-ready + icon derived) | Implemented | `assets/branding/`, `EcBrandLogo`; asset test |
| Official mockup analysed | Implemented | `docs/design/UI_UX_REFERENCE_ANALYSIS.md` |
| Screen inventory + phase mapping | Documented | `docs/design/SCREEN_INVENTORY.md` |
| Monorepo structure | Implemented | `docs/architecture/REPOSITORY_STRUCTURE.md` |
| Shared packages (common_models, api_contracts, validation, utilities) | Implemented | unit tests |
| Design system (tokens, theme, reusable widgets, gallery) | Implemented | 14 widget/unit tests; web build; screenshot of gallery reviewed |
| clinic_web shell | Implemented | 4 tests; `flutter build web` OK |
| doctor_mobile shell (web + Android) | Implemented | 4 tests; web build + debug APK OK |
| patient_mobile shell (Android) | Implemented | 4 tests; debug APK OK |
| Backend foundation + `GET /health` | Implemented | 22 tests; manual `curl` smoke test |
| Firebase environment separation | Documented (+ deny-all rules, env templates) | not deployed |
| Multi-tenant architecture | Documented | `docs/architecture/MULTI_TENANT_ARCHITECTURE.md` |
| Firestore schema (36 collections) | Documented | `docs/database/` |
| API standards | Documented + envelope implemented | `docs/api/API_STANDARDS.md` |
| Security architecture + RBAC matrix | Documented | `docs/security/` |
| Authentication, any business module | Authentication implemented in Phase 1 (below); business modules **not implemented** | |
| Firebase integration / Admin SDK | Implemented in Phase 1 (ADR 012) | TD-01 resolved; TD-17 |
| CI pipeline | Not implemented | TD-06 |

## Test results (2026-11-03)

See `docs/testing/TESTING_STRATEGY.md` §6 for the exact commands and counts.

## Commits

See `git log feature/phase-0-foundation`.

## Phase 1: Authentication and security foundation (branch `feature/phase-1-authentication`)

Legend here: **Tested** = automated tests pass with test doubles; **Unverified live** = not run against real Firebase (TD-17).

| Item | Status | Evidence |
|---|---|---|
| ADR 012–017, TD-01 resolved | Implemented, documented | `MASTER_ARCHITECTURE.md` |
| `AccountStatus`, transitions, `Permission`, `PermissionPolicy`; auth DTOs and error codes | Implemented, tested | `common_models`, `api_contracts` tests |
| Backend Firebase ID-token verification (RS256, claims, key cache) | Implemented, **tested** (generated keys); unverified live | `backend/test/features/auth` |
| Revocation + disabled check, fail-closed | Implemented, tested; unverified live | same |
| `tokenAuthMiddleware` / `accountMiddleware` / `AuthModule.protect()` | Implemented, tested | same |
| `GET /auth/me`, `GET /auth/session`, `POST /auth/profile/initialize`, `PATCH /auth/me`, `POST /auth/logout`, `POST /auth/revoke-sessions` | Implemented, tested | `docs/authentication/API_AUTHENTICATION.md` |
| `POST /auth/account-status` | **Deferred** (no authorized use case) | |
| Account identity (`platform_users`), security events (`platform_audit_logs`) | Implemented; Firestore REST tested with mock HTTP **and against the Firestore emulator (7 tests)** | `ACCOUNT_IDENTITY_MODEL.md` |
| Rate limiting (IP on `/auth/*`, per-user on revoke) | Implemented, tested (per instance) | TD-16 |
| Shared Flutter `app_core` (Firebase repo, Dio client, controller, redirect, screens) | Implemented, tested | 72 tests |
| Clinic Web: login, register, forgot password, loading, unauthorized, suspended | Implemented, tested; web build OK | |
| Doctor: login, forgot password, loading, access denied (no self-registration) | Implemented, tested; web build OK; **Android build not run** | TD-18 |
| Patient: welcome, register, login, forgot password, loading | Implemented, tested; **Android build not run** | TD-18 |
| Route protection, deep links, post-login redirect, open-redirect guard | Implemented, tested | `auth_redirect_test.dart`, `auth_pages_test.dart` |
| Security tests: unauthenticated, spoofed uid/role/tenant/claims, revoked, suspended, no token in logs | Implemented, passing | `auth_routes_test.dart`, `auth_middleware_test.dart` |
| Registration grants no role/tenant/membership | Implemented, tested | |
| Email verification flow (pending → active) | Implemented, tested | |
| Firestore rules (deny-all, reviewed) tested on the emulator | Implemented, **tested** (13 tests + mutation check); rules not deployed | `firebase/rules-tests` |
| Password-reset confirmation screen, registration retry after partial failure | Implemented, tested | `auth_pages_test.dart`, `auth_controller_test.dart` |
| MFA, App Check, device sessions, Auth-emulator tests, CI | **Not implemented / deferred** | TD-06, TD-15, TD-20 |

Commands and counts: see the Phase 1 completion report and `docs/testing/TESTING_STRATEGY.md` (run `scripts/check_all.sh`).

## Phase 2: SaaS platform and multi-tenant management (branch `feature/phase-0-foundation`)

Detailed status per brief module: `docs/phase-2/PHASE_2_IMPLEMENTATION.md`. Summary: backend control plane (applications, provisioning, tenants, plans, subscriptions, entitlements, dashboard, audit), the Firestore document store, indexes, rules tests and the Clinic Web platform/onboarding UI are **implemented and tested** with test doubles and the Firestore emulator. **Deferred:** platform-admin management API, payments, notifications. **Blocked/unverified:** live Firebase, deployed indexes, Android builds.

## Phase 3: Clinic setup, branches, doctors, staff and RBAC (branch `feature/phase-0-foundation`)

| Item | Status | Evidence |
|---|---|---|
| A Clinic profile + private logo | Implemented, tested | `clinic_config_test.dart`, `CLINIC_CONFIGURATION.md` |
| B Operating hours, breaks, holidays, special days, time zone, branch override | Implemented, tested | same |
| C Branches (limit, no delete, last-active protection) | Implemented, tested (+emulator) | `branch_test.dart` |
| D Doctors + `doctor_branch_assignments` | Implemented, tested (+emulator) | `doctor_test.dart` |
| E Staff + secure invitations | Implemented, tested (+emulator); **delivery not configured** (TD-28) | `staff_invitation_test.dart` |
| F/G Centralized RBAC, branch-scoped access | Implemented, tested | `RBAC_PERMISSION_MATRIX.md` |
| H Membership lifecycle | Implemented; owner transfer deferred (TD-29) | |
| Firestore model/rules/indexes | Implemented; rules emulator-tested (20); indexes undeployed (TD-32) | `FIRESTORE_SCHEMA.md` |
| Clinic Web UI (setup, branches, doctors, staff, invitations, roles/access, branch selector, accept page) | Implemented, widget-tested (45); web build OK | `clinic_admin_test.dart` |
| Custom roles, owner transfer, live Firebase, Android builds, tenant audit viewer | **Deferred / unverified** | TD-29, TD-31, TD-32 |

Details and test counts: `docs/phase-3/TEST_REPORT.md`.

## Phase 4: Patient management, identity, family, history and consent (branch `feature/phase-0-foundation`)

| Item | Status | Evidence |
|---|---|---|
| A Patient registration/directory/status (MRN, branch scope, search, limits) | Implemented, tested (+emulator) | `patient_management_test.dart`, `PATIENT_MANAGEMENT.md` |
| B Global patient identity (accounts separate from clinic records) | Implemented, tested | `GLOBAL_PATIENT_IDENTITY.md` |
| Account linking (clinic-issued hashed one-time codes) | Implemented, tested (+emulator) | `PATIENT_ACCOUNT_LINKING.md` |
| C Duplicate detection | Implemented, tested; **merge not implemented** (TD-37) | `DUPLICATE_DETECTION.md` |
| D Family / dependents (account-level, scoped, revocable) | Implemented (API), tested; no clinic UI by design | `FAMILY_AND_DEPENDENT_MANAGEMENT.md` |
| E-G History, allergies, medication history, alerts, emergency contacts | Implemented, tested | `MEDICAL_HISTORY.md`, `ALLERGY_AND_MEDICATION_HISTORY.md` |
| I Consent service (grant/reject/revoke, enforcement) | Implemented, tested | `CONSENT_MANAGEMENT.md` |
| J Patient documents (private, audited, retained) | Implemented, tested; no download button (TD-39) | `PATIENT_DOCUMENT_MANAGEMENT.md` |
| L Patient audit trail | Implemented, tested | `SECURITY_AND_PRIVACY_REVIEW.md` |
| Firestore rules/indexes | Rules tested (24); indexes undeployed (TD-35) | `FIRESTORE_SCHEMA.md` |
| Clinic Web patient UI | Implemented, widget-tested (62 total); web build OK | `patients_test.dart` |
| Live Firebase, Android, profile photo, merge, patient app | **Deferred / unverified** | TD-35…TD-42 |

Test counts: `docs/phase-4/TEST_REPORT.md`.

## Phase 5: Appointments, availability, scheduling and queue (branch `feature/phase-0-foundation`)

| Item | Status | Evidence |
|---|---|---|
| A Doctor availability (sessions, breaks, per branch, versions) | Implemented, tested (+emulator) | `availability_test.dart`, `DOCTOR_AVAILABILITY.md` |
| B Exceptions, holidays, special days, affected-appointment workflow | Implemented, tested | `SCHEDULE_EXCEPTIONS.md` |
| C Backend slot generation | Implemented, tested; fixed-offset zones only (TD-43) | `APPOINTMENT_BOOKING.md` |
| D Appointment types | Implemented, tested | `APPOINTMENT_TYPES.md` |
| E Booking with reservation-based double-booking prevention and idempotency | Implemented, tested incl. concurrency | `DOUBLE_BOOKING_PREVENTION.md` |
| F Walk-ins (never overbook) | Implemented, tested | `WALK_IN_MANAGEMENT.md` |
| G Lifecycle (confirm, cancel, reschedule, check-in, start, complete, no-show) | Implemented, tested | `APPOINTMENT_LIFECYCLE.md` |
| H Calendar (day, week, month, list, doctor/branch filters, availability) | Implemented, widget-tested; simple grid, no drag-and-drop | `scheduling_test.dart` |
| I-K Queue, tokens, check-in, live dashboard | Implemented, tested; polling not push (TD-44) | `QUEUE_AND_TOKEN_MANAGEMENT.md` |
| L Patient appointment timeline | Implemented, tested | |
| M Audit | Implemented, tested | `SECURITY_REVIEW.md` |
| Firestore rules/indexes | Rules tested (25); indexes undeployed (TD-46) | `FIRESTORE_SCHEMA.md` |
| Live Firebase, Android, notifications, payments, consultation | **Deferred / unverified** | TD-43…TD-48 |

Test counts: `docs/phase-5/TEST_REPORT.md`.

## Phase 6: Doctor workspace, consultation, diagnosis, prescriptions, follow-up (branch `feature/phase-0-foundation`, not pushed)

| Item | Status | Evidence |
|---|---|---|
| A Doctor workspace (dashboard, today, queue, patients, follow-ups) | Implemented, widget-tested | `docs/phase-6/DOCTOR_WORKSPACE.md` |
| B Appointment/queue integration (call, start, complete drive Phase 5 queue) | Implemented, tested | `consultation_test.dart` |
| C Patient clinical view (overview, history) | Implemented, tested | `VITALS_AND_PATIENT_CLINICAL_VIEW.md` |
| D Vitals (append-only, unit-validated, calculated BMI) | Implemented, tested | `clinical_records_test.dart` |
| E Consultation lifecycle with amendments and versions | Implemented, tested (+emulator) | `CONSULTATION_WORKFLOW.md` |
| F Diagnosis (manual entry, optional empty catalogue, codes need a system) | Implemented, tested | `DIAGNOSIS_MANAGEMENT.md` |
| G Prescriptions (draft, authorize, numbering, amend, versions) | Implemented, tested; no PDF (TD-52) | `PRESCRIPTION_MANAGEMENT.md` |
| H Clinical templates (pre-fill only) | Implemented, tested; no shipped content (TD-53) | `CLINICAL_TEMPLATES.md` |
| I Laboratory boundary (requests only) | Implemented as a boundary | `LABORATORY_BOUNDARY.md` |
| J Follow-ups with booking | Implemented, tested | `FOLLOWUP_MANAGEMENT.md` |
| Audit (`clinical_audit_logs`, read audits) | Implemented, tested | `SECURITY_REVIEW.md` |
| Firestore rules/indexes | Rules tested (26); indexes undeployed (TD-54) | `FIRESTORE_SCHEMA.md` |
| Live Firebase, Android build, billing, patient app, notifications, lab results, PDF | **Deferred / unverified** | TD-49…TD-56 |

Test counts: `docs/phase-6/TEST_REPORT.md`.

## Phase 7: Billing, payments, refunds, expenses and finance reports (branch `feature/phase-7-implementation`, not pushed)

| Item | Status | Evidence |
|---|---|---|
| Service catalogue, tax rules, price history, billing settings | Implemented, tested | `docs/phase-7/SERVICE_CATALOGUE.md` |
| Invoices (draft, discounts, taxes, finalize, cancel, credit/debit notes) | Implemented, tested | `INVOICE_WORKFLOW.md`, `billing_math_test.dart` |
| Payment collection, partial/multiple payments, allocation, idempotency, numbering | Implemented, tested incl. races | `PAYMENT_COLLECTION.md` |
| Advance payments and patient credit ledger | Implemented, tested | `PATIENT_CREDIT_LEDGER.md` |
| Receipts | Implemented (data + screen); **no PDF** (TD-57) | |
| Refunds (request, approve, reject, complete, retry) | Implemented, tested | `REFUND_WORKFLOW.md` |
| Expenses and categories with approval policy | Implemented, tested; no evidence upload (TD-60) | `EXPENSE_MANAGEMENT.md` |
| Finance dashboard and 6 reports, CSV API | Implemented, tested; on-demand aggregation (TD-61) | `FINANCIAL_REPORTS.md` |
| Clinic Web finance screens | Implemented, widget-tested | `apps/clinic_web/lib/features/finance/` |
| Payment gateway (Razorpay) | **Interface only, not configured** (TD-58) | `gateway.dart` |
| Firestore rules/indexes | Rules tested; 22 indexes undeployed (TD-61) | `FINANCIAL_DATA_SCHEMA.md` |
| Charge-generation policy, patient billing views, PDF, live Firebase | **Deferred / unverified** | TD-57…TD-64 |

Test counts: `docs/phase-7/PHASE_7_TEST_REPORT.md`.

## Phase 8: Patient Android application (branch `feature/phase-8-patient-app`, not pushed)

| Item | Status | Evidence |
|---|---|---|
| Authentication, account setup | Implemented (Phase 1 flow + account creation) | `PATIENT_AUTHENTICATION.md` |
| Profile (view, low-risk edits, completion, deletion request) | Implemented; identity changes and photo deferred (TD-66) | `PATIENT_PROFILE_AND_IDENTITY.md` |
| Clinic and doctor discovery, linking with a clinic code | Implemented, tested | `CLINIC_DISCOVERY_AND_LINKING.md` |
| Booking, appointments, cancel, reschedule, check-in | Implemented, tested incl. races | `PATIENT_APPOINTMENT_WORKFLOW.md` |
| Queue status | Implemented, polling; no other patients exposed | `PATIENT_QUEUE_WORKFLOW.md` |
| Overview, released summaries, prescriptions | Implemented, tested | `PATIENT_MEDICAL_RECORDS.md` |
| Documents, lab reports | **Not available** (TD-68) | |
| Family and dependents | Implemented on Phase 4 relationships | `PATIENT_FAMILY_AND_DEPENDENTS.md` |
| Bills, payments, receipts, refunds | Implemented read-only; no online payment, no PDF | `PATIENT_BILLING.md` |
| Notifications inbox, devices, preferences | Implemented; **push delivery not wired** (TD-67) | `PATIENT_NOTIFICATION_WORKFLOW.md` |
| Consent and privacy | Implemented per purpose with versions | `PATIENT_PRIVACY_AND_SECURITY.md` |
| Android build | **Not built here (no SDK)**; hardening in the manifest unverified (TD-70) | `PATIENT_ANDROID_RELEASE_CHECKLIST.md` |

Test counts: `docs/phase-8/PHASE_8_TEST_REPORT.md`.

## Phase 9: Laboratory management (branch `feature/phase-9-laboratory`, not pushed)

| Item | Status | Evidence |
|---|---|---|
| Test catalogue, categories, clinic-configured ranges with source | Implemented, tested; UI creates single-parameter tests only (TD-72) | `docs/phase-9/` |
| Doctor requests linked to Phase 6 investigation requests | Implemented, tested | `WORKFLOWS.md` |
| Order lifecycle, samples with identity check, recollection | Implemented, tested incl. races | `ARCHITECTURE.md` |
| Structured results, server-computed flags | Implemented, tested | `lab_evaluation.dart` |
| Verification (separation of duty), return, amendment with versions | Implemented, tested | `SECURITY.md` |
| Report PDF, private storage, versions, authenticated download | Implemented, tested; plain text layout (TD-73); GCS unverified live (TD-80) | |
| External laboratory reports | Implemented, tested; no malware scan (TD-76) | |
| Lab dashboard, audit trail | Implemented, tested | `API_SPECIFICATION.md` |
| Clinic Web, Doctor Workspace, Patient app | Implemented, widget-tested; patient app shows structured results, no PDF viewer | |
| Critical-value workflow, lab billing, barcodes, other documents | **Deferred** | TD-74, TD-78, TD-79, TD-68 |

Test counts: `docs/phase-9/TESTING.md`.

## Phase 10: Notifications and operational reports (branch `feature/phase-10-reports-notifications`, not pushed)

| Item | Status | Evidence |
|---|---|---|
| Event outbox, recipients, templates, deliveries, retries, pause, manual retry, health | Implemented, tested incl. races and lease recovery | `docs/phase-10/` |
| In-app notification centres (Clinic Web, Doctor Workspace, patient app) | Implemented, widget-tested | |
| Preferences, essential vs promotional rules | Implemented, tested | `EVENTS_AND_TEMPLATES.md` |
| Appointment and follow-up reminders (clinic-configurable, suppressed when stale) | Implemented, tested; 60 s in-process worker (TD-85) | `ARCHITECTURE.md` |
| FCM push | **Sender and token APIs only; not live, no app registers tokens** (TD-83) | `DELIVERY_AND_CHANNELS.md` |
| Email, SMS, WhatsApp | **Adapter interface only; no provider** (TD-84) | |
| Six operational reports and dashboard | Implemented, tested; on-demand with scan cap, no charts (TD-87) | `REPORTING_DEFINITIONS.md` |
| CSV / PDF exports with secure download and audit | Implemented, tested; synchronous (TD-88) | |
| Not notified: staff bookings, failed payments, new lab orders, security events | **Deferred** (TD-89) | |

Test counts: `docs/phase-10/TESTING.md`.

## Phase 11: Production readiness (branch `feature/phase-11-production-readiness`, not pushed)

| Item | Status | Evidence |
|---|---|---|
| Readiness audit, security assessment, performance baseline, backup drill, runbooks, checklist, risk register | Done | `docs/phase-11/` |
| CI workflow, secret/release-blocker scan, release build script | Added; CI not yet run on GitHub | `.github/workflows/ci.yml`, `scripts/` |
| Release-gate tests (every route authenticated, least privilege, mass assignment, cross-tenant, production config, concurrency) | Passing | `backend/test/security`, `test/config`, `test/perf` |
| Fixes: Android signing fails closed, billing gateway permission, production CORS, `/ready`, log severity | Done (Android change unbuilt) | |
| Emulator backup/restore drill | 3,620 documents, checksums match | `BACKUP_AND_RESTORE.md` |
| **Production readiness** | **NOT READY**: staging/UAT, live Firebase, Android build, managed backup rehearsal, monitoring, legal review open | `FINAL_RELEASE_READINESS_REPORT.md` |

## Phase 12: Global architecture and country configuration (branch `feature/phase-12-country-configuration`)

Legend as above. Verification is by tests with an in-memory store and widget tests; live Firebase/emulator not run (TD-95).

| Item | Status | Evidence |
|---|---|---|
| Country master, IN/UAE baseline, versioned snapshots, admin API (list, create, update, seed) | Implemented, tested | `docs/phase-12/`, `country_test.dart` |
| Typed layered configuration resolution + safe DTO; fail closed | Implemented, tested (cache per instance, TD-97) | `country_resolver.dart` |
| Onboarding country selector; backend validation; tenant legal country; immutability | Implemented, tested | apply page, `application_service.dart`, `tenant_service.dart` |
| Atomic provisioning with country check | Implemented, tested | "approval fails atomically" |
| Dry-run backfill report; audited per-tenant assignment/correction | Implemented, tested (no bulk apply, TD-99) | `country_service.dart` |
| Branch IANA timezone, localized address, country-aware phone/postal | Implemented, tested | `branch_service.dart` |
| Locale-aware formatting, locale resolution, user preference, en/hi/ar representative strings, RTL smoke test | Implemented, tested (full i18n = Phase 13) | `country_config`, `app_core/regional` |
| Platform-admin country screens and backfill report | Implemented, widget-tested | `countries_pages.dart` |
| New permissions (read / manage / migrate) | Implemented, tested | `permissions.dart` |
| Firestore index, rules-test paths | Added, **not deployed/run** | `firestore.indexes.json` |
| Live Firebase, emulator, Docker build | **Not run** | TD-95 |
| GST/VAT, payment gateways, ABDM, UAE exchange, FX, multi-region deployment | **Not implemented** (excluded) | |

## Phase 13: Internationalization and localization (branch `feature/phase-13-internationalization`)

| Item | Status | Evidence |
|---|---|---|
| gen-l10n resources (en + ar, hi, ta starter packs), completeness tool in `check_all.sh` | Implemented, tested | `docs/phase-13/TRANSLATION_COMPLETENESS.md` |
| Locale resolution, per-user language on the account, language menu in all apps | Implemented, tested | `localization_test.dart`, `localization_backend_test.dart` |
| RTL (directional fixes, LTR data fields, identifiers), Unicode input | Implemented, widget-tested; screens not individually audited (TD-105) | design_system / app tests |
| `RegionalDisplay` (clinic-zone time, locale numbers, currency decimals) replacing three formatters | Implemented, tested | `LOCALIZATION_AUDIT.md` |
| Translated flows: auth/status, validation/sign-in failures, navigation, status words, design-system texts, reminder templates (ar/hi/ta) | Implemented (representative); **most screen text still English** (TD-102) | |
| Template bidi safety, document-language hook | Implemented, tested | `SECURITY_AND_PRIVACY.md` |
| Native-speaker/professional translation review, device font verification, screen-reader testing | **Not done** (TD-104, TD-108) | |

## Phase 14: Country compliance framework (branch `feature/phase-14-compliance-framework`)

Verified by in-memory/API and widget tests; emulator and live Firebase not run (TD-95). **Registers are unvalidated drafts (TD-109); no compliance, certification or integration is claimed.**

| Item | Status | Evidence |
|---|---|---|
| Versioned registers per country/jurisdiction/authority; India (4) and UAE (4) baseline drafts; impact reports | Implemented, tested | `docs/phase-14/` |
| Applicability (unknown by default, reviewer-set), evidence workflow, effective status, no "compliant" value | Implemented, tested | `compliance_api_test.dart` |
| Practitioner/facility credential register, verification, expiry states | Implemented, tested | |
| Expiry alerts through the notification worker | Implemented; tested with a recording notifier | TD-111/-112 |
| Clinic Web: clinic compliance page; platform overview, review queue, reviewer screen | Implemented, widget-tested; English only (TD-110) | |
| ABDM/ABHA | **Readiness checklist only; no integration and no claim** | `in-abdm-readiness` |
| UAE authority integrations, regulator submissions, legal validation | **Not implemented / not done** | |

## Phase 15: Tax, invoicing and e-invoicing foundations (branch `feature/phase-15-tax-invoicing`)

Verified by in-memory/API tests; emulator not run. **No tax rates, thresholds or exemptions are shipped; nothing is filed or transmitted; no compliance claim.**

| Item | Status | Evidence |
|---|---|---|
| Effective-dated tax policies, verification workflow, baseline shells (India GST, UAE VAT, no rates) | Implemented, tested | `docs/phase-15/` |
| Policy lines on invoices (supply, exemptions, zero-rating), frozen and re-checked at finalization | Implemented, tested | `tax_test.dart` |
| Rounding modes; integer arithmetic | Implemented, tested | |
| Issue snapshot, seller legal name/tax number settings | Implemented, tested | |
| Concurrency-safe numbering; credit/debit notes with tax part | Implemented, tested (in-memory store) | |
| Tax summary report (JSON/CSV) | Implemented, tested | PDF not built |
| E-invoice contract and state machine | Implemented; **live provider disabled** | TD-122 |
| Clinic Web UI for the above | **Not implemented** | TD-118 |
| GST/VAT filing, live e-invoicing, tax content verification | **Not implemented / not done** | TD-116 |

## Phase 16: International payments (branch `feature/phase-16-international-payments`)

Verified by in-memory/API tests; emulator not run. **No real provider, no live mode, no card data. Sandbox adapter only.**

| Item | Status | Evidence |
|---|---|---|
| Provider-neutral adapter contract, lifecycle, credential references, sandbox adapter | Implemented, tested | `docs/phase-16/` |
| Country/currency/provider eligibility (candidates cannot be enabled), live hard-disabled | Implemented, tested | |
| Intents, verified webhooks, replay protection, amount/currency verification, payment recording | Implemented, tested | `gateway_test.dart` |
| Provider refunds, settlement facts, disputes, inquiry | Implemented, tested | |
| Reconciliation queue, stale list, resolution, provider health, rotation, runbook | Implemented, tested | |
| Real provider adapters; live activation; Clinic Web/patient UI; settlement import | **Not implemented** | TD-124..129 |

## Phase 12 (code gaps): PDFs, platform administrators, configurable roles (branch `feature/phase-12-code-gaps`, merged via PR #9)

| Item | Status | Evidence |
|---|---|---|
| Invoice, receipt and prescription PDFs (staff and patient APIs, Clinic Web buttons) | Implemented, tested; no button in the mobile apps (TD-132) | `backend/lib/features/documents/` |
| Platform administrator management | Implemented, tested | `backend/lib/features/platform/admins/`, `/platform/admins` screen |
| Clinic-configurable role permissions | Implemented, tested; built-in roles only (TD-133) | `backend/lib/features/clinic/roles/`, Roles tab editor |

Production readiness is unchanged: **not ready** (`docs/phase-11/`).

## QA fixes, 7 Dec 2026 (branch `feature/apply-country-empty-state`, uncommitted)

| Bug | Status | Evidence |
|---|---|---|
| BUG-1 Phone numbers of any country (E.164, landlines, UAE, SMS/WhatsApp destination) | Fixed, tested | `packages/country_config` phone tests, `backend/test/features/patients/patient_registration_qa_test.dart`, SMS tests in `notification_test.dart`, `apps/clinic_web/test/patients_test.dart` |
| BUG-2 Duplicate check: a phone match is always reviewed; phone + address and name + exact DOB are high | Fixed, tested | duplicate detection group in `patient_management_test.dart`; `docs/phase-4/DUPLICATE_DETECTION.md` |
| BUG-3 Lost-answer retries: idempotent patient, branch, plan and subscription creation | Fixed, tested | `patient_registration_qa_test.dart`, `patients_test.dart` |
| BUG-4 Walk-in registration (age instead of DOB, optional address) | Fixed, tested | as above |
| BUG-5 Patient record shows the branch name | Fixed, tested | as above |
| BUG-6 Currency always shown; follows the country (settings and billing) | Fixed, tested | `clinic_config_test.dart` (currency group), `gateway_test.dart`, `clinic_admin_test.dart` |
| BUG-7 Holiday names; "Tue, 26 Jan 2027 · Republic Day", sorted | Fixed, tested; no yearly repeat (TD-137) | `clinic_admin_test.dart` |
| BUG-8 Scrollable sidebar (clinic and platform portals share `EcNavScaffold`) | Fixed, tested | `packages/design_system/test/widgets_test.dart` |
| BUG-9 Weekly hours: closed days aligned, day names on one line | Fixed, tested | `clinic_admin_test.dart` |
| BUG-10 Plan form: errors shown by the button, unexpected errors caught, "24,990" accepted, idempotent | Fixed, tested | `control_plane_test.dart` |
| BUG-11 Accessibility tree on web (semantics always on; loading buttons keep their name) | Fixed, tested | `patients_test.dart` (accessibility) |

## Platform admin: plans, subscriptions and audit log as filterable tables, 7 Dec 2026 (branch `feature/apply-country-empty-state`, uncommitted)

| Item | Status | Evidence |
|---|---|---|
| Shared table components: `EcDataTable` / `EcTableText` (header row, hover, row open on tap/Enter, sideways scroll when narrow) and `EcDateRangeFilter` (presets + custom range) | Implemented, tested | `packages/design_system/test/data_table_test.dart`; gallery |
| `TableListScreen`: summary strip, filter bar (date range, choices, text, "Clear filters"), result count, cursor paging, filtered-empty state | Implemented, tested | `apps/clinic_web/lib/features/shared/table_list_screen.dart`; `control_plane_test.dart` ("platform tables and filters") |
| Plans: catalogue totals, table (price, trial, limits, features, clinics, status, updated), status / billing / created-date filters; detail split into pricing, usage limits, features, record and a clinics table; form grouped into sections | Implemented, tested | `plans_pages.dart`; `GET /platform/subscription-plans/summary`; `platform_list_filters_test.dart` |
| Subscriptions: table with clinic name, plan version, price, start/end ("lapsed N days ago"), effective vs recorded status; status / plan / tenant filters; date range on created or end date (renewals due) | Implemented, tested | `subscriptions_pages.dart`; `platform_list_filters_test.dart` |
| Audit log: table (when, action, category, target, clinic, actor, reason), date range + category / action / tenant / actor filters that combine, entry details with before/after | Implemented, tested | `audit_page.dart`; `platform_list_filters_test.dart` |
| 12 composite indexes for the new filter combinations | Added, **not deployed** (deploy with the indexes before releasing the backend change) | `firebase/firestore.indexes.json`; index test in `platform_list_filters_test.dart` |
| Compact buttons no longer stretch: header actions, button rows and dialog actions (all three apps) take their label's width, still filling tight slots; full-size buttons unchanged; loading keeps the width | Fixed, tested | `ec_button.dart` (`EcSizes.compactButtonMinWidth`); `packages/design_system/test/button_layout_test.dart`; full `check_all.sh` |

## Bulk CSV import, 8 Dec 2026 (branch `feature/apply-country-empty-state`, uncommitted)

| Item | Status | Evidence |
|---|---|---|
| Import of patients, doctors, staff, services (with prices) and appointment types: template download, column guide, server-side check without writes, review of problems by line, import of valid rows with progress, report of rows not imported (re-importable), recent imports | Implemented, tested | `docs/api/BULK_IMPORT.md`; `/clinic/import/{kind}`; `apps/clinic_web/test/imports_test.dart` |
| Backend `/imports` API (spec, template, check, start, chunks, complete, history, detail); create services gained `dryRun` | Implemented, tested | `backend/lib/features/imports/`; `backend/test/features/imports/import_test.dart` |
| Shared RFC 4180 CSV reader/writer (comma or semicolon, quotes, line breaks, BOM, formula-safe output) | Implemented, tested | `packages/utilities/lib/src/csv.dart`; `csv_test.dart` |
| Known limits (TTL policy for `import_chunks`, fields not importable, page must stay open) | Open | TD-142 |

## Clinic web layout and patient table, 8 Dec 2026 (branch `feature/apply-country-empty-state`, uncommitted)

| Item | Status | Evidence |
|---|---|---|
| Clinic frame: navy side panel grouped into Front desk, Laboratory, Billing & finance, Insights, Practice setup and Administration (role-filtered, collapsible, drawer on phones); header with breadcrumb, branch selector, language, notifications and account menu (clinic profile, sign out); footer with legal line, tagline and environment badge; only the page changes on navigation (no transition) | Implemented, tested | `clinic_shell.dart`; `packages/design_system/lib/src/widgets/ec_app_layout.dart`; `clinic_layout_test.dart`; `app_layout_test.dart` |
| Patients as a data table, 20 per page: patient (initials, preferred name, app link), MRN, age / sex, date of birth, masked phone, branch (when several), registered, status; search, status and gender filters; "Showing 21–40 of 45 patients", first / previous / next, "Page 2 of 3" | Implemented, tested | `patients_pages.dart`; `table_list_screen.dart` (`pageSize`); `EcPagination` |
| `GET /patients?withTotal=true` returns `meta.page.total` | Implemented, tested | `patient_service.dart`; `patient_management_test.dart` |
| Other clinic lists (doctors, staff, appointments, invoices, ...) still use cards / "Load more"; clinic overview is still a profile page, not a dashboard | Open | Next step |

## Queue board, 8 Dec 2026 (branch `feature/apply-country-empty-state`, uncommitted)

| Item | Status | Evidence |
|---|---|---|
| Queue menu: today at the selected branch as a carousel of doctor cards (doctor, booked / waiting / done, now serving and next token, every appointment in time order with token and live state, link to the appointment); summary of the branch day; arrows and sideways scroll; refreshes every 15 s; branch picker when the header shows all branches | Implemented, tested | `queue_board_page.dart`; `queue_board_test.dart` |
| Single-doctor queue (call, skip, priority, complete) moved to `/clinic/queue/doctor`, opened from a card or an appointment | Implemented, tested | `queue_page.dart`; `scheduling_test.dart` |
| `GET /queues/board` | Implemented, tested | `queue_service.dart` (`board`); `queue_test.dart` ("day board") |

## Clinic overview dashboard, 8 Dec 2026 (branch `feature/apply-country-empty-state`, uncommitted)

| Item | Status | Evidence |
|---|---|---|
| `/clinic` is the owner / front-desk dashboard for the selected branch: greeting and date in the branch time zone; Book / Walk-in / Register buttons; amber "needs attention" strip (unverified profile, doctors without hours, bookings clashing with leave or holidays, draft invoices), each row linking to a filtered list; KPIs (appointments today, next patient, walk-ins, collected today); today's schedule with check-in chips; doctors today; coming up; bookings this week bar chart (holiday / closed / leave baselines, today navy, fully booked red); plan usage and clinic profile | Implemented, tested | `features/dashboard/overview_page.dart`, `overview_logic.dart`; `overview_logic_test.dart` (18), `overview_page_test.dart` (10) |
| Each card loads and fails on its own (retry per card); results are kept 60 s so returning to the page shows them at once and refreshes in the background; refresh button and pull-to-refresh | Implemented, tested | `overview_page_test.dart` |
| Cards, buttons and attention rows follow `/members/current/permissions` and the appointments feature | Implemented, tested | `overview_page_test.dart` ("cards the user may not open") |
| `/clinic/overview` redirects to `/clinic`; Appointments accepts `?attention=1`; Invoices accepts `?status=draft` | Implemented, tested | `app_router.dart`; `overview_page_test.dart` |
| `GET /front-desk/today`, `GET /front-desk/week`; `usage` and `billingInterval` on entitlements | Implemented, tested | `front_desk_service.dart`; `front_desk_test.dart` (5) |
| Reported bug "`/doctors?status=active&branchId=` returns one doctor" | Not reproduced: dev data and the backend query return all 3 assigned doctors; regression test added | `front_desk_test.dart` ("doctors of a branch") |
| Upgrade link on the plan card | Built 12 Dec 2026: "Change plan" opens the Plan page (ADR 119) | `plan_page_test.dart` |

## Dev QA fixes, 8 Dec 2026 (branch `feature/apply-country-empty-state`, uncommitted)

| Item | Root cause | Fix | Evidence |
|---|---|---|---|
| Doctors missing from the branch doctor list | Not reproduced. Dev data has 3 active `doctor_branch_assignments` for the branch; the backend query reads exactly those; every `/doctors?status=active&branchId=br_MbXj…` call in the Cloud Run log (07:35–09:05 UTC) returned 3,298 bytes, the same as the 3-doctor unfiltered list. No backfill needed | Regression tests only | `qa_dev_8dec_test.dart` (backend: assign after creation, unassign; web: availability and booking pickers) |
| Doctor leave also shown as a branch holiday | `GET /schedule-exceptions?branchId=` filtered by branch only, so a doctor's leave at the branch came back with the holidays; its Cancel then called the branch route, which 404s for a doctor's record | `scope=branch|doctor` (+ `doctorId`) on the API; `FilterOp.eq` with null maps to Firestore `IS_NULL`; the holidays card asks for `scope=branch` | backend and web `qa_dev_8dec_test.dart`; store contract test |
| Week view cuts off days | The week column drew `take(12)` rows a day without saying so; and week/month asked for one page of 100, so a week over 100 bookings lost rows at random inside a day | Calendars read every page (`rangeProvider`, up to 2,000 rows, then a warning); the week shows every booking with the day's count; cancelled/rescheduled struck through | web `qa_dev_8dec_test.dart` (two pages, 26 on one day, month counts, cap warning) |
| Appointment type not limited to the doctor | `specialities` was stored on types but never applied; the form did not show it | `doctorIds` added; rule enforced in every booking path (422); `/appointment-types?doctorId=`; form "Available for"; Book / Walk-in / Reschedule list the doctor's types | backend and web `qa_dev_8dec_test.dart` |
| `#/clinic/overview` "no routes" on dev | Route missing in the deployed build | Redirect to `/clinic` (in the overview change, not yet deployed) | `overview_page_test.dart` |

## Team profile cards and role avatars, 8 Dec 2026 (branch `feature/apply-country-empty-state`, uncommitted)

| Item | Status | Evidence |
|---|---|---|
| 25 custom SVG role avatars (8 roles × female / male / emblem + generic), generated from `packages/design_system/tool/generate_role_avatars.dart` into `assets/illustrations/avatars/` and the design_system package | Implemented, tested | `role_avatar_test.dart` (every asset bundled, plain shapes only) |
| `EcRoleAvatar`, `EcProfileCard`, `EcRoleChoiceTile` in the design system; gallery sections | Implemented, tested | `role_avatar_test.dart` (labels, 340/800 px layouts, tile semantics) |
| Add / edit doctor and staff: live profile card preview (name, role, gender, designation, contacts); optional gender chips; staff role chosen from illustrated role tiles | Implemented, tested | `team_profiles_test.dart` (8) |
| Doctor and staff profile pages open with the profile card; lists show the avatar on every row | Implemented, tested | `team_profiles_test.dart` |
| Staff `gender` (optional, validated like doctors) on create, update, detail and CSV import; doctors already had it but the form did not ask | Implemented, tested | `staff_invitation_test.dart` |
| Role and gender labels on these screens are English; localization of Clinic web is a separate change | Resolved by the localization change below | `l10n_screens_test.dart` |

## Clinic web localization, 8 Dec 2026 (branch `feature/apply-country-empty-state`, uncommitted)

| Item | Status | Evidence |
|---|---|---|
| Every Clinic web page, dialog, side-panel entry, section header, breadcrumb (including New / Edit / Import / Details), the footer, status chips, unread counts, roles and the "7 y · Female" format come from the one `app_core` ARB bundle (116 → 2,486 keys; no second i18n system) in en, ta, hi and ar | Implemented, tested | `l10n_shell_test.dart` (5), `l10n_screens_test.dart` (3: every nav page plus 15 sub-pages and the Day/Week/Month/List views per language) |
| API statuses, roles, sex, payment methods, appointment sources, branch/clinic types and notification channels map to labels (`statusLabel`, `memberRoleLabel`, `sexLabel` and per-feature helpers); wire values unchanged | Implemented, tested | `display_l10n_test.dart` |
| Counts use ICU plurals (no concatenation); Latin tokens in translated sentences are isolated with `context.ltr` in RTL | Implemented, tested | `display_l10n_test.dart`, `localization_test.dart` |
| Dates and clock times via `RegionalDisplay` (`shortDate`, `calendarDate`, `dayMonth`, `monthYear`, `clock`, `clockRange`); Arabic always uses Western digits (also after Flutter registers its Arabic-Indic date symbols); stored and API values stay ISO | Implemented, tested | `display_l10n_test.dart`; digit guard in `l10n_screens_test.dart` |
| Booking and reschedule dates use the date picker and show the day in the user's language; the value sent is still `YYYY-MM-DD` | Implemented, tested | `scheduling_test.dart` |
| Long Tamil/Hindi labels: buttons end with an ellipsis instead of overflowing; booking confirm button and month-cell counts grow or shrink to fit | Implemented, tested | `l10n_screens_test.dart` (fails on any overflow) |
| Completeness check: `tool/l10n_report.dart --check` (in `check_all.sh`) fails when ta, hi or ar lacks an English key, has an extra or empty key, or a placeholder differs; real ICU parsing | Implemented, tested | `localization_test.dart`; verified by removing one Arabic key (exit 1) |
| `tool/gen_arb.py` retired (it would overwrite the ARB files with its 116 keys) | Done | `scripts/l10n_merge.js` replaces it |
| Visual check of Notifications, Patients, Appointments (Day/Week/Month/List, next week), Book appointment in all four languages; Arabic mirrors with correct arrows | Done (rendered screenshots, not committed) | — |
| Server-provided text (notification titles, consent catalogue, API errors, import row errors, audit codes, report definitions) stays English | Known limitation | TD-103 |
| Translations are machine-assisted and need native-speaker review | Known limitation | `docs/phase-13/TRANSLATION_COMPLETENESS.md` |

## Clinic-provisioned login, 12 Dec 2026 (branch `feature/clinic-provisioned-login`, uncommitted)

| Item | Status | Evidence |
|---|---|---|
| Backend creates or finds the Firebase login, binds invitations / patient grants to it, sends the set-password e-mail and reports the real delivery status | Implemented, tested | `provisioned_login_test.dart`, `auth_infrastructure_test.dart` |
| Auto-activation at the first verified sign-in (new logins); accept / decline for existing logins | Implemented, tested | `provisioned_login_test.dart`, app_core `auth_pages_test.dart`, patient `portal_test.dart` |
| Public activation link (`/activate`), first password only, per-IP limit | Implemented, tested | `provisioned_login_test.dart`, app_core `auth_pages_test.dart`, `dio_auth_api_test.dart` |
| Patient self sign-up removed (app and API) | Implemented, tested | `portal_test.dart`, `app_shell_test.dart`, `provisioned_login_test.dart` |
| Clinic web: Give app access on staff / doctor / patient forms; App access section on the patient Identity tab | Implemented; patient tab tested | `patients_test.dart` |
| Live e-mail delivery on dev, Firebase template wording | Not verified | Manual step (plan §10) |

## Push messages and live updates, 12 Dec 2026 (branch `feature/clinic-provisioned-login`, uncommitted)

ADR 118; flow and event matrix in `docs/phase-10/PUSH_AND_LIVE_UPDATES.md`.

| Item | Status | Evidence |
|---|---|---|
| Front-desk bookings and walk-ins notify the patient; the appointment's doctor hears about bookings, moves, cancellations and check-ins (front desk and patient app), never about their own changes | Implemented, tested | backend `app_notification_flow_test.dart` |
| Push payload: `eazyclinic_updates` Android channel, high priority, resource ids for taps | Implemented, tested | `app_notification_flow_test.dart` |
| `packages/app_push`: FCM token, permission, notification bar while open, taps, live refresh on push and on resume | Implemented, tested | `push_controller_test.dart`, `live_updates_test.dart` |
| Patient and doctor apps: register after sign-in, unregister on every sign-out, pull-to-refresh | Implemented, tested | patient `portal_test.dart`, doctor `workspace_test.dart`, app_core `auth_controller_test.dart` |
| Patient app API client wiring (portal calls failed with "Could not load your account") | Fixed | patient `main.dart`; covered by the APK on dev |
| `NOTIFICATIONS_FCM_ENABLED=true` on dev and a live check on a phone | Not done | Needs a dev deploy (approval) |
| Reliable reminders on Cloud Run | Open | TD-143 |

## Plan page and plan change requests, 12 Dec 2026 (branch `feature/clinic-provisioned-login`, uncommitted)

ADR 119; flow and rules in `docs/phase-2/PLAN_CHANGE_REQUESTS.md`.

| Item | Status | Evidence |
|---|---|---|
| Clinic web Plan page (Administration → Plan, `plan.manage`): current plan, usage, other active plans with Upgrade / Downgrade, warnings for limits already exceeded and features lost, request with an optional message, withdraw, history with the platform's note | Implemented, tested | `plan_page_test.dart` |
| `GET /clinics/current/plan`, `POST /clinics/current/plan-change-requests`, `…/{id}/cancel`; one waiting request per clinic; works while the subscription has lapsed, not while the tenant is suspended | Implemented, tested | backend `plan_change_request_test.dart` |
| New clinic permission `plan.manage` (owner, clinic admin by default) | Implemented, tested | `plan_change_request_test.dart` ("owner and clinic admin may ask") |
| Platform Plan requests list and detail; approve (runs the audited plan change) with an optional note, reject with a reason; pending count on the platform dashboard | Implemented, tested | backend and web tests above |
| In-app notice to the requester when the platform decides | Implemented, tested | `plan_change_request_test.dart` |
| Firestore indexes for `plan_change_requests` | Added, checked | `platform_list_filters_test.dart` |
| E-mail to the platform team about new requests; online subscription payment | Not built | Limits in the plan document |

## Mobile back navigation and platform admin layout, 12 Dec 2026 (branch `feature/clinic-provisioned-login`, uncommitted)

ADR 120.

| Item | Status | Evidence |
|---|---|---|
| Shared `AppBackHandler` and `openPage` / `replacePage` / `leavePage` helpers in `app_core`: back closes dialogs first, returns to the previous page, goes up to the section, then Home; double press to exit on Home | Implemented, tested | `app_core/test/app_back_handler_test.dart` (10) |
| Patient app: shell wrapped; detail pages (appointments, clinics, records, notifications, family, privacy) open on top | Implemented, tested | `patient_mobile/test/portal_test.dart` "back button and gesture" (3) |
| Doctor app: shell wrapped; patients, consultations, prescriptions and notification settings open on top; a new prescription version replaces the page | Implemented, tested | `doctor_mobile/test/workspace_test.dart` "back button and gesture" (3) |
| Fix: consultation unsaved-changes guard never switched on (flag set without a rebuild), so back discarded typed notes | Fixed, tested | "unsaved consultation notes are never lost to back" fails without the fix |
| Platform admin uses the clinic layout: grouped side panel, breadcrumb (Details / New / Edit), account menu, footer; shared `shell_kit.dart` | Implemented, tested | `control_plane_test.dart` "same layout as the clinic", "the account menu shows the role" |
| Checked on a real phone (gesture navigation and 3-button) | Not yet | Needs the rebuilt debug APKs |
