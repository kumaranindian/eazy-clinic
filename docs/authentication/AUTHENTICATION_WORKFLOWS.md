# Authentication Workflows

## 1. Sign in
1. User enters email/password (validated locally: email format, password present).
2. Firebase SDK signs in (`signInWithEmailAndPassword`). Errors map to one generic message for wrong password / unknown user.
3. App calls `POST /auth/profile/initialize` (creates the profile on first use, records the login).
4. Backend returns the session (`accountStatus`, `accessGranted`, `platformRole?`, `memberships`).
5. `AuthController` decides: `Authenticated` | `AccessDenied(reason)` | error. Router redirects accordingly.

## 2. Registration (Clinic Web)

Patients no longer register themselves: their clinic creates the account (section 8, ADR 117). Clinic owners still register on Clinic Web to apply for a clinic.

Fields: full name, email, password, confirm password, terms/privacy checkbox. Firebase creates the identity → display name set →
token refreshed → verification e-mail sent → `POST /auth/profile/initialize` → status `pending` → "Verify your email" screen.
After the user clicks the link: "I've verified my email" reloads the user, force-refreshes the token and re-asks the backend, which
activates the account (`pending → active`) from the verified token claim.
Doctor app: no self-registration (staff are invited, Phase 3).

## 3. Forgot password
Email → Firebase `sendPasswordResetEmail` → always the same "Check your email" confirmation screen (`/password-reset-sent`), whether or not the address has an account. Rate-limit / invalid-email / network errors stay on the form.

### Partial failure during registration
If the Firebase account is created but `profile/initialize` fails (offline/5xx), the user stays signed in, sees the retry screen, and **Try again** re-runs session resolution, which initializes the profile. The Firebase identity is never created twice and the backend never creates a duplicate profile (Firestore `create` with precondition; a lost race reuses the existing document). Tested.

## 4. Session restoration (app start)
State is `AuthResolving` (loading screen; **all** routes held, deep link remembered). If Firebase has a stored user →
`GET /auth/session` (a missing profile triggers one `profile/initialize`). Result → `Authenticated`/`AccessDenied`/`AuthFailed` (offline → retry screen)
or `Unauthenticated` for dead sessions (`session_revoked`, `token_expired`, `unauthenticated`), which also calls Firebase sign-out.
Passwords are never stored; Firebase persists its own refresh token in platform storage; the app keeps no tokens.

## 5. Logout
`POST /auth/logout` (best effort, optional `allDevices` → revokes refresh tokens) → Firebase `signOut` → state cleared → router closes protected routes.
If the SDK sign-out fails the local state is still cleared and the failure is reported.

## 6. Deep links
Protected location while signed out → `/login?from=<path>`. After sign-in the user returns to `from` only if it is an internal path
(not `//host`, `://`, backslashes, or an auth screen).

## 7. Manual verification checklist (needs a dev Firebase project)
1. Create a dev Firebase project, enable Email/Password, set `FIREBASE_PROJECT_ID`, run backend with ADC (service account with Firebase Auth Admin + Datastore User).
2. Register → verify email arrives → `platform_users/{uid}` exists as `pending` → verify → "I've verified" → `active`.
3. Set `platformRole: super_admin` manually in the console for a test user → Clinic Web admits.
4. Call `POST /auth/revoke-sessions`, confirm old token → 401 `session_revoked`.
5. Disable the user in the console → 403 `account_disabled`.
6. Confirm `platform_audit_logs` entries contain no tokens or e-mails.

## 8. Clinic-provisioned login (ADR 117)

1. The clinic adds a doctor, staff member or patient with an e-mail and keeps "Give app access" ticked (or uses *Give app access* later).
2. The backend finds the Firebase login for that e-mail or creates one without a password.
   - **New login:** Firebase e-mails a link to set the password. The person sets it, signs in to their app and confirms the e-mail if asked. At that sign-in the access starts by itself (the role at the clinic, or the patient record linked to a new patient account).
   - **Existing login:** nothing is e-mailed. After signing in, the person sees "Clinic access waiting for you" and accepts or declines.
3. Manual fallback: the clinic copies the activation link (`/activate?token=…`, 7 days, once) from the dialog and sends it another way. The page lets a new login choose its first password; an existing login is only told to sign in.
4. Expired e-mail link: "First time here? Set your password" (or *Forgot password*) on the sign-in screen sends a new one.
