# Clinic-Provisioned Login – Implementation Plan

Status: **Approved and implemented** (12 Dec 2026) as ADR 117 in
`docs/architecture/MASTER_ARCHITECTURE.md`. Open points: see §10 of the
implementation notes below.

## 1. Why

Today doctors and staff must register themselves on clinic web through a link
the administrator copies by hand (no e-mail is sent, TD-28), and patients
register themselves in the Patient app and then link a clinic record with a
one-time desk code. The product owner wants the clinic to be the only entry
point:

- The clinic adds the doctor, staff member or patient **with an e-mail
  address**.
- That person signs in to their app with that e-mail. The first password is
  set through an e-mail Firebase sends automatically; later resets use
  *Forgot password*.
- A copyable activation link remains available to the administrator as a
  manual fallback (e.g. to send over WhatsApp).

## 2. Decisions taken (product owner, 12 Dec 2026)

| # | Question | Decision |
|---|---|---|
| D1 | Clinic adds a patient whose e-mail already has a login | The patient **approves the connection in the Patient app**; nothing is shared until they accept. |
| D2 | Patient self sign-up | **Removed.** Only clinic-added patients can use the Patient app. |
| D3 | When is app access created | A **"Give app access"** checkbox on the add/edit forms, **ticked by default**. |
| D4 | Doctors and staff | **Both** the automatic set-password e-mail **and** the manual activation link. |

## 3. How it works

### 3.1 Provisioning (backend, one transaction per person)

When a doctor, staff member or patient is saved with *Give app access*:

1. Look up the Firebase user by e-mail (`accounts:lookup` by email).
2. **No user** → create one with the e-mail and display name, **no password**,
   `emailVerified=false` (Identity Toolkit `accounts` create, service
   account). Record `provisionedBy` / `provisionedAt`.
3. **User exists** → do not touch the Firebase account (never reset someone
   else's password); the grant waits for the person's approval (3.3).
4. Write a pending **access grant** bound to that Firebase **uid** (not just
   the e-mail): the existing `tenants/{t}/invitations` record for doctors and
   staff (gains `uid`, `channel`), and a new `patient_clinic_links` doc with
   `status: 'pending_activation' | 'pending_approval'` for patients.
5. New user only → trigger the **set-password e-mail**: Identity Toolkit
   `accounts:sendOobCode` (`PASSWORD_RESET`), called with the service account.
   Firebase sends it; no e-mail provider is needed.
6. Audit entry (`account.provisioned`, `account.setup_email_sent`).

The response tells staff exactly what happened: "Set-password e-mail sent to
…", or "This e-mail already has an EazyClinic login – they will see your
invitation when they sign in", plus a **Copy activation link** button.

### 3.2 First sign-in (new user)

1. The person opens the e-mail and sets a password on Firebase's page (the
   link is valid ~1 hour; afterwards *Forgot password* in the app sends a
   fresh one – the app's sign-in page shows "First time? Set your password").
2. They sign in to the Doctor / Patient app (or clinic web for staff).
3. **E-mail ownership** is required before any access: if Firebase did not
   already mark the e-mail verified when the password was set (to be
   confirmed on dev, see §8), the existing *Verify your e-mail* screen sends
   the verification e-mail automatically.
4. On the first request with a verified token, the backend **activates every
   pending grant bound to this uid**: member created (doctor/staff), patient
   link set to `linked` and `patients.patientAccountId` filled, consent
   recorded, audit written. Same writes as today's invitation accept and code
   claim – the code paths are shared, not duplicated.

### 3.3 Existing login (D1, and doctors who already work at another clinic)

Nothing activates automatically. After sign-in the app shows
**"Clinic X added you as {Doctor | Patient} – Accept / Decline"**
(Patient app: Clinics tab + a banner on Home; Doctor app: a screen before the
access-denied page; clinic web: the same for staff). Accept runs the same
activation as 3.2 step 4; Decline marks the grant `declined` and tells the
clinic.

### 3.4 Manual activation link (D4)

- *Copy activation link* (detail page and after save) issues the existing
  7-day, single-use, hash-stored token, now pointing to a **public**
  clinic web page `/activate?token=…`.
- New user: the page shows the e-mail (read-only) and asks for a password;
  `POST /api/v1/account-activation` sets it (`accounts:update`, service
  account), then signs them in. E-mail verification still applies (3.2 step 3)
  – the link proves the clinic handed it over, not that the person owns the
  inbox.
- Existing user: the page asks them to sign in and then shows Accept (3.3).
- Resend / revoke work as today; a new link invalidates the old one.

### 3.5 Patients

- *Give app access* is offered only for adult patients with an e-mail.
  Children stay under a guardian; the existing guardian / clinic-verified
  code flow is unchanged.
- The Patient app loses **Create account** and **Set up your profile**: the
  patient account is created by provisioning (name, phone, date of birth come
  from the clinic record, the patient can edit their own contact details).
- A signed-in user with no patient account (e.g. a self-registered dev user)
  sees "Your clinic hasn't given you app access yet" instead of the setup
  form. `POST /patient-accounts` (self-create) is disabled for patient users.
- The desk **link code** stays as a fallback (no e-mail, dependents, records
  added before this change).

### 3.6 Clinic owners

Unchanged: clinic owners still register themselves on clinic web (clinic
onboarding). Self sign-up therefore stays enabled in Firebase; enforcement is
in the backend, which grants nothing to an account no clinic provisioned.

## 4. Security review (CLAUDE.md §4, §7, §13)

| Risk | Control |
|---|---|
| Staff mistype the e-mail → a stranger gets clinical access or another patient's records | Re-enter e-mail field on the forms; access only after the owner of that inbox sets a password **and** verifies; existing logins must actively Accept (D1); clinic can revoke at any time; every step audited. |
| E-mail matching alone grants records (§7 rule 5/6, §19 rule 14) | The grant is created by an authorised clinic user after in-person registration (clinic authorisation) and bound to a uid; activation needs proven inbox ownership (identity verification). Recorded as ADR 117, which amends ADR 035's "code only" rule. |
| Resetting a stranger's password | Provisioning never sends a set-password e-mail or sets a password for a login it did not create. |
| E-mail flooding / enumeration | Resend rate-limited per person and per staff user; responses do not reveal whether an e-mail belongs to another clinic's patient (only "already has a login"). |
| Cross-tenant data | Unchanged: grants carry the tenant from the server-side record; activation re-checks role, branch and seat as invitation accept does today. |
| Deactivated / removed person | Deactivate or revoke cancels pending grants and, as today, deactivates the membership / unlinks. The Firebase login is not deleted (it may serve other clinics). |

## 5. Work breakdown

**Backend**
- `FirebaseAuthAdmin`: `lookupByEmail`, `createUser`, `sendPasswordSetupEmail`,
  `setPassword` (+ `FakeAuthAdmin` support in tests).
- `AccountProvisioningService` (new, `features/auth/application/`), used by
  doctor, staff and patient create/update and by a new
  `POST /{doctors|staff|patients}/{id}/app-access` (grant / resend / revoke).
- Invitations: bind to uid, auto-activate on verified sign-in, accept/decline
  endpoints for existing logins, public `POST /account-activation`.
- Patients: provisioned patient account + `patient_clinic_links` pending
  states; `GET/POST /patient-accounts/me/pending-connections` (accept /
  decline); self-create disabled.
- Account resolution: activate pending grants when the token becomes verified.

**Clinic web**
- Doctor, staff and patient forms: *Give app access* (default on), confirm
  e-mail.
- Detail pages: *App access* status (Not given / E-mail sent / Active /
  Declined), Resend e-mail, Copy activation link, Revoke.
- Public `/activate` page; existing invitation list keeps working.

**Doctor app** – pending-invitation Accept screen; sign-in page
"First time? Set your password"; access-denied text updated.

**Patient app** – remove Create account / profile setup; "First time? Set
your password"; pending clinic connections (Accept / Decline); no-access
screen.

**Firebase console (manual, per environment)** – Authentication → Templates →
Password reset: sender name "EazyClinic", subject/body worded for both first
password and reset ("Set or reset your EazyClinic password").

**Docs** – ADR 117; AUTHENTICATION_WORKFLOWS, ACCOUNT_IDENTITY_MODEL,
FIREBASE_AUTH_CONFIGURATION; phase-3 INVITATION_WORKFLOW; phase-4
PATIENT_ACCOUNT_LINKING, GLOBAL_PATIENT_IDENTITY; DATABASE_SCHEMA;
SECURITY_ARCHITECTURE; RBAC matrix; TD-28 (partly resolved); screen inventory.

## 6. Tests

- Unit: provisioning decisions (new vs existing user, minors, no e-mail,
  checkbox off), grant state transitions, rate limits.
- API: create-with-access for doctor / staff / patient; resend; revoke;
  activation link (valid, expired, reused, wrong person); auto-activation only
  for the bound uid and only with a verified e-mail; Accept / Decline;
  self-create refused; cross-tenant attempts; role escalation through a grant.
- Existing invitation, linking and family suites must stay green.
- Flutter: forms (checkbox, confirm e-mail), app-access panel, `/activate`
  page, Patient app without registration, pending-connection screens.
- Manual on dev: real e-mails for a new doctor, a new patient and an existing
  login, on the APKs and clinic web.

## 7. Delivery

Branch `feature/clinic-provisioned-login`. Order: backend + tests → clinic
web → apps → docs → `scripts/check_all.sh` and `scripts/security_scan.sh` →
dev deployment only with approval.

## 8. Open points to confirm during implementation

1. Whether completing Firebase's password-reset page marks the e-mail
   verified (decides whether a second, verification e-mail is needed).
2. Existing dev data: self-registered patient accounts keep working; no
   migration is planned unless requested.


## Implementation notes (12 Dec 2026)

- Backend: `AccountProvisioner` (`backend/lib/features/auth/application/`),
  `InvitationService` (staff and doctors), `PatientAppAccessService`
  (`backend/lib/features/patients/app_access_service.dart`), activation hooks in
  `AuthModule`, public `/account-activation` routes in `ClinicModule`.
- Endpoints: `POST /patients/{id}/app-access` (`sendEmail` optional),
  `.../resend`, `.../revoke`, `GET .../app-access`;
  `GET /me/invitations`, `POST /me/invitations/{tenantId}/{invId}/accept|decline`;
  `GET /me/patient-invitations`, `POST /me/patient-invitations/{tenantId}/{patientId}/accept|decline`;
  `GET|POST /account-activation` (public). `POST /staff` and `POST /invitations`
  take an optional `sendEmail`. Every invitation / grant response carries
  `delivery.status`: `email_sent`, `email_failed`, `not_sent` or `existing_login`.
- Apps: `PendingAccessPanel` (accept/decline) on the access-denied screen
  (Doctor), the no-clinic landing (Clinic web) and the patient app's no-access
  screen; `/activate?token=` page in every app (links point at Clinic web);
  "First time here? Set your password" on sign-in. Patient app: sign-up removed.
  Clinic web: "Give app access" checkbox on the staff, doctor (needs a branch)
  and patient (adults with an e-mail) forms; App access section on the patient
  Identity tab (give, resend, withdraw); the invite dialog reports the real
  delivery status.
- Tests: `backend/test/features/clinic/provisioned_login_test.dart` (25),
  `auth_infrastructure_test.dart` (Identity Toolkit calls), route security
  sweep; app_core `auth_pages_test`, `auth_redirect_test`,
  `dio_auth_api_test`; clinic web `patients_test` (app access group);
  patient app `portal_test` (account access group).

### 10. Still open

1. **Live check on dev**: whether completing Firebase's password-reset flow
   marks the e-mail verified. If not, the person sees the existing
   verify-email screen once after the first sign-in (no code change needed).
2. **Firebase console**: reword the password-reset e-mail template so a first
   password reads naturally ("Set your EazyClinic password"). Manual step.
3. **Existing dev data**: invitations created before this change have no
   bound uid; `resend` provisions them. Patients who self-registered keep
   their accounts (self-create is only switched off for new ones).
4. The Firebase reset link expires after about an hour; "Forgot password" /
   "Set your password" on the sign-in screen sends a fresh one.
