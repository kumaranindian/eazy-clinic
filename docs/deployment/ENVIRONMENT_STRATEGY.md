# Environment Strategy

Status: **Documented.** Nothing was deployed in Phase 0. Dev has been deployed since 8 Dec 2026 (section 7); staging and production have not.

## 1. Environments

| | dev | staging (UAT) | production |
|---|---|---|---|
| Purpose | Daily development, emulators | Pre-release verification, demos, UAT | Real clinics and patients |
| Firebase project | own project (`<name>-dev`) | own project (`<name>-staging`) | own project (`<name>-prod`) |
| Data | Synthetic only | Synthetic/anonymised only | Real, regulated |
| Razorpay | Test keys | Test keys | Live keys |
| Who can deploy | Developers | Maintainers after review | **Only with explicit approval** (CLAUDE.md §19) |
| Android app id | `com.avail404.<app>.dev` (flavor, planned) | `.staging` | `com.avail404.<app>` |
| Config source | local `environments/dev/*` (git-ignored real files) | CI secrets / platform config | Secret manager / platform config |

Rules: environments never share projects, data, service accounts, API keys or buckets. Real patient data never enters dev/staging. Project names above are placeholders.

## 2. Configuration channels

| Consumer | Mechanism | Validation (implemented) |
|---|---|---|
| Backend | Environment variables (`environments/<env>/backend.env.example`) | `AppConfig.fromEnvironment`: `APP_ENV` required, `PORT` range, `LOG_LEVEL`, CORS origins (https and no wildcard outside dev), `FIREBASE_PROJECT_ID` required outside dev → exit 78 |
| Flutter apps | `--dart-define-from-file=environments/<env>/app.json` → `APP_ENV`, `API_BASE_URL` (+ Firebase client identifiers in Phase 1) | `ClientConfig.validated`: known env, absolute URL, https outside dev, no loopback in production; invalid → "Configuration error" screen |

Backend secrets (service account, Razorpay key/secret, webhook secret) are provided by the hosting platform, never in files in the repo and never in apps.

## 3. Firebase configuration (per environment)

| Area | Plan |
|---|---|
| Projects | One per environment, created by the owner; IDs placed in git-ignored files / secret manager. `firebase/.firebaserc.example` shows aliases `dev`, `staging`, `production`. |
| Authentication | Email/password (+ MFA for privileged roles), phone OTP for patients; authorised domains per environment; sign-in providers decided in Phase 1 (see UI analysis D-1…D-3). |
| Firestore | Native mode, one region (India, e.g. `asia-south1`; confirm with legal/data-residency review). Rules deny-all; indexes from `firebase/firestore.indexes.json`. |
| Storage | One bucket per environment, same region; deny-all rules; backend-issued signed URLs. |
| FCM | Per-environment Android apps; server key/credentials only in backend. |
| Web app config | Public Firebase web config per environment (client identifiers are not secrets) passed via `--dart-define-from-file`; no `firebase_options.dart` committed until Phase 1 decides (flavor-aware generation). |
| Android app config | `google-services.json` per flavor, **git-ignored**, supplied by CI/dev machine. |
| Backend | Application Default Credentials / workload identity; least-privilege service account per environment. |

## 4. Deployment targets (proposal, to be confirmed in Phase 1/11)

- Backend: container (Dockerfile, built from repo root) on Cloud Run per environment, min instances 0/1, HTTPS only, regional with Firestore.
- Web apps: Firebase Hosting (site per app per environment) or equivalent; build with the environment's define file.
- Android: internal testing track for staging; production via Play Console with signed bundles (keystore in a secret store).
- Backups: scheduled Firestore exports per environment (Phase 11).

## 5. Promotion flow

`feature/*` → PR → `develop` (deploys to dev) → release branch/tag → staging verification (smoke + security suite) → **explicit approval** → production.
Rollback: redeploy previous container/hosting release; data migrations must be backward compatible (expand → migrate → contract).

## 6. Checklist before the first deploy of any environment

- [ ] Project and billing created by owner · [ ] rules and indexes deployed to that project only · [ ] service accounts least-privilege · [ ] secrets in store ·
[ ] CORS origins exact · [ ] `APP_ENV` and project IDs verified in `/health`-independent config check · [ ] logging/monitoring and alerts on · [ ] backups configured (prod).

## 7. Dev deployment (first done 8 Dec 2026)

Only **dev** (`eazy-clinic-dev`) is deployed. Staging and production are not.

| Part | Where | How it was deployed |
|---|---|---|
| Backend | Cloud Run `eazyclinic-backend`, `asia-south1` (same region as Firestore), public ingress, min 0 / max 3 instances, 512 MiB | Image built by Cloud Build from the repo root with `backend/Dockerfile` into Artifact Registry `asia-south1-docker.pkg.dev/eazy-clinic-dev/eazyclinic/backend:<commit>`; `gcloud run deploy` |
| Backend identity | Service account `eazyclinic-backend@eazy-clinic-dev` | Roles: `datastore.user`, `firebaseauth.admin`, `firebasecloudmessaging.admin` (project); `storage.objectAdmin` on the dev bucket only. No keys created. |
| Backend config | Cloud Run env vars | `APP_ENV=dev`, `LOG_LEVEL=info`, `FIREBASE_PROJECT_ID`, `STORAGE_BUCKET`, `TRUST_FORWARDED_FOR=true`, `DEPLOYMENT_REGION=asia-south1`, `CORS_ALLOWED_ORIGINS` = the two dev Hosting origins + `localhost:5000/5001`. No payment credentials. |
| clinic_web | Firebase Hosting default site `https://eazy-clinic-dev.web.app` | `flutter clean`, then `flutter build web --release --pwa-strategy=none` with a copy of `environments/dev/app.json` whose `API_BASE_URL` is the Cloud Run URL; output copied to `firebase/build/clinic_web` (git-ignored; Hosting cannot serve outside `firebase/`); `firebase deploy --only hosting` |
| Rules and indexes | Firestore + Storage | `firebase deploy --only firestore:rules,firestore:indexes,storage` from `firebase/` |

Hosting headers are in `firebase/firebase.json`. The Content-Security-Policy is **report-only** in dev until it has been checked against the running app. In Hosting, a later header rule overrides an earlier one for the same key, so the order of the cache rules matters. Flutter's file names (`main.dart.js`, `flutter_bootstrap.js`) do not change between builds, so everything except images and fonts is `no-cache` (revalidated by ETag) and the offline-first service worker is turned off; otherwise browsers keep running the previous deploy (TD-141).

Always `flutter clean` before a deploy build: a cached build kept a web plugin registrant from before `shared_preferences` was added, so the plugin was never registered and every storage call failed (TD-141).

The local `environments/dev/app.json` keeps `http://localhost:8080`, so `flutter run` still uses a local backend.

### Dev deploy log

| Date (UTC) | Backend revision / image tag | clinic_web | Notes |
|---|---|---|---|
| 8 Dec 2026 01:18 | `00001-cfm` | First Hosting release | First dev deployment (`b0c99f6`) |
| 8 Dec 2026 08:21 | `00002-2cs` / `b0c99f6-imp-1349` | — | Patient import |
| 8 Dec 2026 10:52 | `00003-t7p` / `b0c99f6-l10n-1620` | Rebuilt (`flutter clean`, `--pwa-strategy=none`) | Uncommitted working tree on `feature/apply-country-empty-state`: clinic web localization (en/ta/hi/ar), clinic overview dashboard (`/front-desk/today`, `/front-desk/week`), queue board, dev QA fixes, team profile cards. No rules or index changes. Roll back with `gcloud run services update-traffic eazyclinic-backend --to-revisions eazyclinic-backend-00002-2cs=100` and a Hosting rollback in the Firebase console |
| 12 Dec 2026 07:00 | `00004-6jg` / `4898015-login-1225` | Rebuilt (`flutter clean`, `--pwa-strategy=none`) | Uncommitted working tree on `feature/clinic-provisioned-login`: clinic-provisioned login (ADR 117). Firestore indexes deployed first (collection-group `invitations.uid`, `patient_app_access.uid`, `patient_app_access.tokenHash`). Patient self sign-up off (no `allowPatientSelfSignup`). Debug-signed doctor and patient APKs built against this backend. Roll back with `gcloud run services update-traffic eazyclinic-backend --to-revisions eazyclinic-backend-00003-t7p=100` and a Hosting rollback in the Firebase console |
