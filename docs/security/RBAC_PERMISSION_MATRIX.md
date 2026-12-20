# RBAC Permission Matrix

Status: **Documented default policy.** Not implemented. Defaults below are the platform's starting
point; **Clinic Owners can adjust permissions within platform-defined bounds** (CLAUDE.md §5). Enforcement is
backend-only; the apps merely read the resolved permission list to adapt the UI.

Legend: ✔ allowed · ◐ limited (see note) · ✖ denied · ⚙ off by default, owner can enable. "Own" = only records the user is
directly involved in. All ◐ and ✔ on patient data additionally require tenant + branch scope, and are audited.

## 1. Permission model

- Permission = `<resource>.<action>` string from one catalogue (shared, `common_models`, added in Phase 3).
- Role = named set of permissions (`roles/{id}` in the tenant, seeded from platform defaults, `system: true` roles cannot be deleted).
- Member = role + per-member overrides (`permissionOverrides.allow/deny`) + branch scope.
- Bounds: certain permissions can never be granted to certain roles (e.g. `consultation.finalize` and `prescription.issue` only to roles linked to a verified doctor profile; `tenant.delete`/`billing.plan` only Owner).

## 2. Platform roles

**Phase 2 implementation:** platform permissions enforced by the backend on every `/platform/*` route:

| Permission | Super Admin | Support Admin |
|---|---|---|
| `platform.dashboard.read`, `applications.read`, `tenants.read`, `plans.read`, `subscriptions.read` | ✔ | ✔ |
| `platform.applications.review` (start review, request info, approve, reject, notes) | ✔ | ✖ |
| `platform.tenants.manage` (suspend, reactivate, close, retry provisioning) | ✔ | ✖ |
| `platform.plans.manage`, `platform.subscriptions.manage` | ✔ | ✖ |
| `platform.entitlements.override` | ✔ | ✖ |
| `platform.audit.read` | ✔ | ✖ |

Clinic owners get **no** platform permission; their only Phase 2 access is their own clinic's entitlement view. Granting/revoking `platformRole` through an API is deferred (TECHNICAL_DEBT TD-22); today it is set by hand with Admin credentials.

**Phase 1 implementation:** `platform_users/{uid}.platformRole` is written server-side only. `PermissionPolicy` (in `common_models`) defined
`platform.users.revoke_sessions` (super admin), `platform.users.read` (super admin, support admin) and `platform.users.change_status` (super admin, no endpoint yet).
Clinic and patient role mappings are intentionally empty and denied by default until Phases 3/4. The table below is the target matrix.

| Permission | Super Admin | Platform Support Admin |
|---|---|---|
| Platform dashboard | ✔ | ✔ |
| Approve / suspend tenants | ✔ | ✖ |
| Manage subscription plans | ✔ | ✖ |
| View tenant & subscription status | ✔ | ✔ |
| Manage platform users | ✔ | ✖ |
| View platform audit logs | ✔ | ◐ (own actions + support cases) |
| Read tenant clinical data | ✖ (break-glass only, audited, time-boxed, approved) | ✖ |

## 3. Clinic roles: default matrix

| Permission | Owner | Admin | Doctor | Reception | Nurse | Accountant | Lab Tech | Pharmacist |
|---|---|---|---|---|---|---|---|---|
| **Clinic setup** (profile, hours, policies) | ✔ | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ | ✖ |
| Branch manage | ✔ | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ | ✖ |
| Subscription / plan view & change | ✔ | ◐ view | ✖ | ✖ | ✖ | ✖ | ✖ | ✖ |
| Role & permission configuration | ✔ | ◐ (cannot grant above own level) | ✖ | ✖ | ✖ | ✖ | ✖ | ✖ |
| Staff invite / activate / deactivate | ✔ | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ | ✖ |
| Doctor profile manage | ✔ | ✔ | ◐ own non-critical fields | ✖ | ✖ | ✖ | ✖ | ✖ |
| **Patient registration** | ✔ | ✔ | ✔ | ✔ | ✔ | ◐ (billing identity only) | ✖ | ✖ |
| Patient search / demographics read | ✔ | ✔ | ✔ | ✔ | ✔ | ◐ (name, UHID, contact) | ◐ (patients with lab orders) | ◐ (patients with prescriptions) |
| Patient demographics edit | ✔ | ✔ | ✔ | ✔ | ◐ | ✖ | ✖ | ✖ |
| **Medical history read** | ◐ ⚙ | ◐ ⚙ | ✔ authorised (treating relationship) | ◐ restricted (allergies/alerts only) | ✔ (branch, active visit) | ✖ | ◐ (relevant to orders) | ◐ (allergies) |
| Medical history edit | ✖ | ✖ | ✔ | ✖ | ◐ (allergies, vitals) | ✖ | ✖ | ✖ |
| Vitals record | ✖ | ✖ | ✔ | ✖ | ✔ | ✖ | ✖ | ✖ |
| **Appointments** create/reschedule/cancel | ✔ | ✔ | ✔ own | ✔ | ◐ view | ✖ | ✖ | ✖ |
| Availability & slot configuration | ✔ | ✔ | ✔ own | ✖ | ✖ | ✖ | ✖ | ✖ |
| Queue manage (token, call, skip) | ✔ | ✔ | ✔ own queue | ✔ | ✔ | ✖ | ✖ | ✖ |
| **Consultation** create/edit draft | ✖ | ✖ | ✔ | ✖ | ◐ (vitals section) | ✖ | ✖ | ✖ |
| Consultation finalize / amend | ✖ | ✖ | ✔ (author; amend with reason) | ✖ | ✖ | ✖ | ✖ | ✖ |
| Consultation read (finalized) | ◐ ⚙ | ◐ ⚙ | ✔ authorised | ✖ | ◐ branch/active | ✖ | ✖ | ✖ |
| Diagnosis | ✖ | ✖ | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ |
| **Prescription** create/issue | ✖ | ✖ | ✔ (issuing doctor authorises) | ✖ | ✖ | ✖ | ✖ | ✖ |
| Prescription view / print issued | ◐ | ◐ | ✔ | ✔ (print) | ◐ | ✖ | ✖ | ✔ |
| Medicine catalogue manage | ✔ | ✔ | ◐ propose | ✖ | ✖ | ✖ | ✖ | ✔ |
| Clinical templates manage | ✔ | ✔ | ◐ own variants ⚙ | ✖ | ✖ | ✖ | ✖ | ✖ |
| **Lab** order | ✖ | ✖ | ✔ | ✖ | ◐ ⚙ | ✖ | ✖ | ✖ |
| Lab result entry / report upload | ✖ | ✖ | ✖ | ✖ | ◐ ⚙ | ✖ | ✔ | ✖ |
| Lab result review | ✖ | ✖ | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ |
| **Invoice** create / finalize | ✔ | ✔ | ⚙ | ✔ | ✖ | ✔ | ✖ | ⚙ |
| Invoice void / credit note | ✔ | ✔ (approval) | ✖ | ✖ | ✖ | ✔ (approval) | ✖ | ✖ |
| **Payment collect** (cash/UPI/card/online) | ✔ | ✔ | ⚙ | ✔ | ✖ | ✔ | ✖ | ⚙ |
| Refund initiate / approve | ✔ approve | ✔ approve | ✖ | ◐ initiate | ✖ | ◐ initiate (approval required) | ✖ | ✖ |
| Expense manage | ✔ | ✔ | ✖ | ✖ | ✖ | ✔ | ✖ | ✖ |
| **Financial reports** | ✔ | ✔ | ◐ own earnings ⚙ | ✖ | ✖ | ✔ | ✖ | ✖ |
| Clinical / operational reports | ✔ | ✔ | ◐ own | ◐ operational | ✖ | ✖ | ✖ | ✖ |
| Documents upload | ✔ | ✔ | ✔ | ✔ | ✔ | ✖ | ✔ (reports) | ✖ |
| Documents view (clinical) | ◐ ⚙ | ◐ ⚙ | ✔ authorised | ✖ | ◐ | ✖ | ◐ (reports) | ✖ |
| Follow-ups manage | ✔ | ✔ | ✔ | ✔ | ◐ | ✖ | ✖ | ✖ |
| Notification templates/settings | ✔ | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ | ✖ |
| Audit log view | ✔ | ◐ (non-clinical) | ◐ own actions | ✖ | ✖ | ◐ (financial) | ✖ | ✖ |
| Data export (patients, finance) | ✔ (approval trail) | ◐ | ✖ | ✖ | ✖ | ◐ (finance) | ✖ | ✖ |

Notes:
- "Authorised" for doctors = the doctor is the treating doctor on an appointment/consultation for that patient, or holds an explicit, audited grant (e.g. referral within the same tenant).
- Owner/Admin clinical read is ⚙ (off by default) because administration does not need clinical content; when enabled it is audited like any clinical access.
- Reception sees only safety-relevant alerts (e.g. allergy flag) to schedule safely, not notes or diagnoses.

## 4. Patient-side roles

| Permission | Patient (adult, own account) | Authorized caregiver / guardian |
|---|---|---|
| View own profile; edit contact details | ✔ | ◐ for dependent, per `scope` |
| Link to a clinic record (with clinic authorization + consent) | ✔ | ◐ for dependent |
| Discover clinics/doctors | ✔ | ✔ |
| Book / cancel / reschedule appointments | ✔ | ◐ per scope |
| Queue status | ✔ | ◐ per scope |
| View prescriptions, lab reports, history **of clinics they are linked to** | ✔ | ◐ per scope + consent |
| Manage consents (grant/revoke) | ✔ | ◐ for dependent (guardian of minor) |
| Manage family relationships | ✔ | ✖ (cannot grant further access) |
| See other clinics' data | ✖ | ✖ |

Dependent-minor rules (age thresholds, transition to own account at majority) are decided in Phase 4 with legal input.

## 5. Implementation requirements (Phase 3)

1. One permission catalogue; backend policy helper `can(ctx, permission, {resource})`.
2. Table-driven unit tests generated from this matrix: for each role × permission assert allow/deny.
3. UI reads `GET /members/me` → permission list; hides actions but never relies on it.
4. Changing a member's role/permissions writes an audit entry and revokes that user's refresh tokens.
5. This matrix and the code must not diverge: updating one requires updating the other in the same change.

## Phase 3 clinic permissions
The implemented clinic matrix is in `docs/phase-3/RBAC_PERMISSION_MATRIX.md`.

## Phase 4 patient permissions
| Permission group | Owner | Admin | Doctor | Nurse | Receptionist | Others |
|---|---|---|---|---|---|---|
| patients.view/create/update/duplicates | ✔ | ✔ | ✔ | ✔ | ✔ | |
| patients.status (activate/deactivate/archive) | ✔ | ✔ | | | | |
| patients.link_account | ✔ | ✔ | | | ✔ | |
| history.view | ✔ | | ✔ | ✔ | | |
| history.manage | ✔ | | ✔ | | | |
| allergies / medications view+manage | ✔ | | ✔ | ✔ | | |
| alerts.view | ✔ | ✔ | ✔ | ✔ | ✔ | |
| alerts.manage (clinical categories also need clinical rights) | ✔ | ✔ | ✔ | ✔ | ✔ | |
| consents.view/manage | ✔ | ✔ | ✔ | ✔ | ✔ | |
| patient_documents view/manage | ✔ | | ✔ | ✔ | | |
| patient_audit.view | ✔ | ✔ | | | | |

Administrators run the clinic but do not read clinical information by default. Verifying clinical information needs the **doctor** role (not just a permission).

## Phase 5 scheduling permissions
| Permission | Owner | Admin | Doctor | Nurse | Receptionist |
|---|---|---|---|---|---|
| appointment_types.view | ✔ | ✔ | ✔ | ✔ | ✔ |
| appointment_types.manage | ✔ | ✔ | | | |
| availability.view | ✔ | ✔ | ✔ | ✔ | ✔ |
| availability.manage | ✔ | ✔ | | | |
| availability.manage_own | | | ✔ (own profile) | | |
| appointments.view | ✔ | ✔ | ✔ | ✔ | ✔ |
| appointments.book | ✔ | ✔ | ✔ | | ✔ |
| appointments.manage (confirm, cancel, reschedule, no-show, notes) | ✔ | ✔ | | | ✔ |
| appointments.check_in | ✔ | ✔ | | ✔ | ✔ |
| appointments.cancel_checked_in | ✔ | ✔ | | | ✔ |
| appointments.consult (start, complete) | ✔ | | ✔ (own patients) | | |
| queue.view | ✔ | ✔ | ✔ | ✔ | ✔ |
| queue.operate | ✔ | ✔ | ✔ | ✔ | ✔ |
| queue.consult | ✔ | | ✔ (own queue) | | |
| queue.priority | ✔ | ✔ | | | |

Accountants, lab technicians and pharmacists have no scheduling access.

## Phase 6 clinical permissions
| Permission | Owner | Admin | Doctor | Nurse | Receptionist |
|---|---|---|---|---|---|
| consultations.view | ✔ | | ✔ (own) | | |
| consultations.view_all | ✔ | | | | |
| consultations.manage / finalize | ✔ held, cannot author* | | ✔ (own) | | |
| vitals.view / vitals.record | ✔ held* | | ✔ | ✔ | |
| prescriptions.view / manage / finalize | ✔ held, cannot author* | | ✔ (own) | | |
| followups.view | ✔ | ✔ | ✔ | ✔ | ✔ |
| followups.manage | ✔ held, cannot author* | | ✔ | | |
| investigations.request | ✔ held, cannot author* | | ✔ | | |
| clinical_templates.view / manage | ✔ | ✔ | ✔ | | |
| clinical_templates.manage_clinic, clinical_catalogue.manage | ✔ | ✔ | | | |
| clinical_audit.view | ✔ | | | | |

*The owner holds every permission, but clinical authoring additionally requires the `doctor` role with a linked `doctorId` (ADR 048), so an owner reads but never authors. Admin deliberately has no clinical read/write permission. Source of truth: `ClinicRolePolicy`.

## Phase 7 financial permissions
Full matrix and rules: `docs/phase-7/FINANCIAL_RBAC.md`. Owner and admin hold all 24 billing permissions; the accountant holds billing, payment, refund request/process, expenses (not approval) and finance reports; the receptionist bills and collects but cannot discount, adjust, cancel, approve or see finance; clinical and support roles hold none. The accountant still has no `patients.view`.

## Phase 9 laboratory permissions
| Permission | Owner | Admin | Doctor | Nurse | Lab technician | Receptionist / Accountant |
|---|---|---|---|---|---|---|
| `lab.tests.view` | ✔ | ✔ | ✔ | ✔ | ✔ | |
| `lab.tests.manage` | ✔ | ✔ | | | | |
| `lab.orders.view` | ✔ | ✔ | ✔ (own orders) | ✔ | ✔ | |
| `lab.orders.manage` | ✔ | ✔ | | | ✔ | |
| `lab.samples.manage` | ✔ | ✔ | | ✔ | ✔ | |
| `lab.results.enter` | ✔ | | | | ✔ | |
| `lab.results.view` | ✔ | | ✔ (verified only) | | ✔ | |
| `lab.results.verify` | ✔ | | ✔ | | ✔ | |
| `lab.reports.publish` | ✔ | | ✔ | | ✔ | |
| `lab.reports.view` | ✔ | | ✔ (own, published) | | ✔ | |
| `lab.external.manage` | ✔ | ✔ | | | ✔ | |
| `lab.dashboard.view` | ✔ | ✔ | | | ✔ | |
| `lab.audit.view` | ✔ | | | | | |

Results, reports and the audit trail belong to the clinical permission set, so the administrator does not hold them (as in Phase 6). Verification additionally requires a different person from the one who entered the result. Source of truth: `ClinicPermission` and `ClinicRolePolicy` in `packages/common_models`.

## Phase 10 permissions
| Permission | Owner | Admin | Others |
|---|---|---|---|
| `reports.view` | ✔ | ✔ | every clinic role (the data of each section still needs that module's own permission; doctors see only their own work) |
| `reports.export` | ✔ | ✔ | |
| `notifications.manage` (templates, deliveries, retry, channels, settings, health) | ✔ | ✔ | |

Own notification inbox, preferences and devices need no permission beyond membership. Report sections require: appointments `appointments.view`, queues `queue.view`, patients `patients.view` (not doctors), consultations `consultations.view` (own) or `view_all`, laboratory `lab.dashboard.view`, billing `finance.reports.view`.

## Phase 14 additions (implemented)

| Permission | Clinic Owner | Clinic Admin | Others | Platform Super Admin | Platform Support |
|---|---|---|---|---|---|
| `compliance.view` (checklist, credentials, evidence list/download) | ✔ | ✔ | ✖ | – | – |
| `compliance.manage` (upload evidence, maintain credentials) | ✔ | ✔ | ✖ | – | – |
| `platform.compliance.read` (registers, overview, clinic dashboards) | – | – | – | ✔ | ✔ |
| `platform.compliance.manage` (create/update/seed registers) | – | – | – | ✔ | ✖ |
| `platform.compliance.review` (applicability, evidence review/files, requirement status, credential verification) | – | – | – | ✔ | ✖ |

No clinic role can approve evidence or confirm applicability.

## Plan change requests (ADR 119, implemented)

| Permission | Clinic Owner | Clinic Admin | Others | Platform Super Admin | Platform Support |
|---|---|---|---|---|---|
| `plan.manage` (Plan page, request and withdraw a plan change) | ✔ | ✔ | ✖ | – | – |
| `platform.subscriptions.read` (list and read requests) | – | – | – | ✔ | ✔ |
| `platform.subscriptions.manage` (approve, reject) | – | – | – | ✔ | ✖ |

No clinic role can change its own plan; approval is always a platform decision.

## Phase 15 additions (implemented)

| Permission | Super Admin | Support Admin | Clinic roles |
|---|---|---|---|
| `platform.tax.read` | ✔ | ✔ | – |
| `platform.tax.manage` (edit policies) | ✔ | ✖ | – |
| `platform.tax.verify` (verify a policy as a tax specialist) | ✔ | ✖ | – |

Clinic roles reuse `billing.view`, `billing.finalize`, `billing.adjust`, `billing.settings.manage`, `finance.reports.view/export`.

## Phase 16 additions (implemented)

| Permission | Owner | Admin | Accountant | Others | Super Admin | Support |
|---|---|---|---|---|---|---|
| `gateway.manage` (configure, rotate) | ✔ | ✔ | ✖ | ✖ | – | – |
| `gateway.reconcile` (reconciliation, sync, resolve) | ✔ | ✔ | ✔ | ✖ | – | – |
| `platform.payments.read` | – | – | – | – | ✔ | ✔ |
| `platform.payments.manage` | – | – | – | – | ✔ | ✖ |

Existing `payment.collect` starts an intent; `refund.process` sends an approved refund to the provider.

## Phase 12 (code gaps): clinic-configurable permissions and platform administrators
The matrices above are the **defaults**. A clinic owner (`roles.manage`) can grant extra permissions to a built-in role or remove default ones (`PUT /roles/{role}/permissions`, `POST /roles/{role}/permissions/reset`). Effective permissions are `(defaults + granted) - revoked`, resolved on the server on every request. Fixed rules: the owner role cannot be edited and always holds everything; `roles.manage` cannot be granted to any other role; only known clinic permissions are accepted; clinical authoring still needs the doctor role with a linked doctor profile; every change needs a reason and is audited (`role.permissions_changed`, `role.permissions_reset`).

Platform: `platform.admins.manage` (super admin only) grants or removes `super_admin` / `platform_support_admin` for an existing, active, e-mail-verified account. Nobody changes their own role and the last active super admin cannot be removed. Support admins can list administrators but not change them.
