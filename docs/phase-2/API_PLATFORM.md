# Platform and Onboarding API (Phase 2)

Base `/api/v1`. Standard envelope, `Authorization: Bearer <Firebase ID token>`, pagination via `?limit=` (1–100, default 25) and `?cursor=` (opaque), response `meta.page {limit, hasMore, nextCursor}`.
Unknown body fields on write endpoints → 422 `not_allowed`. Mutating platform endpoints are rate limited (120/min/user); application submission 5/hour/user.
Platform routes need an **active** account **and** the listed permission from the server-side `platformRole` (Super Admin: all; Support Admin: the read permissions only). Missing permission → 403 `forbidden` (also for non-existent ids, so existence is not revealed to unauthorised users).

## Applicant (active account)
| Method & path | Purpose |
|---|---|
| `POST /clinic-applications` | Submit `{clinic{name,type,registrationNumber?,email,phone,website?,description?}, address{line1,line2?,city,state,country,postalCode}, owner{fullName,email,phone,designation?}, expectations{doctors,staff,monthlyPatients}, preferredPlanId?}` → 201 |
| `GET /clinic-applications/my` | Own applications (paged) |
| `GET /clinic-applications/{id}` | Own application with status history (others: 404) |
| `POST /clinic-applications/{id}/respond` | `{message, clinic?/address?/owner?/expectations? (partial corrections)}` when information was requested |
| `POST /clinic-applications/{id}/withdraw` | Withdraw an open application |

## Platform
| Method & path | Permission | Notes |
|---|---|---|
| `GET /platform/dashboard` | `dashboard.read` | Counts, plan distribution, recents. `monthlyRecurringRevenue.available=false` |
| `GET /platform/clinic-applications` | `applications.read` | `?status=&q=` (name prefix, or exact `app_…` id) |
| `GET /platform/clinic-applications/{id}` | `applications.read` | Full detail, history, internal notes |
| `POST …/{id}/start-review` | `applications.review` | submitted → under_review |
| `POST …/{id}/request-information` | `applications.review` | `{message}` |
| `POST …/{id}/approve` | `applications.review` | `{confirm:true, planId?, startTrial?, note?}`; actor ≠ applicant |
| `POST …/{id}/reject` | `applications.review` | `{reason}` |
| `POST …/{id}/notes` | `applications.review` | `{note}` (internal, never shown to applicants) |
| `GET /platform/tenants`, `GET …/{id}` | `tenants.read` | `?status=&q=`; detail includes owner, application, subscription, provisioning job, last audit entries |
| `POST …/{id}/suspend`, `reactivate` | `tenants.manage` | `{reason}` |
| `POST …/{id}/close` | `tenants.manage` | `{reason, confirm:true}` |
| `POST …/{id}/retry-provisioning` | `tenants.manage` | |
| `GET/POST /platform/subscription-plans`, `GET/PATCH …/{id}` | `plans.read` / `plans.manage` | List `?status=&billingInterval=&from=&to=` (range on `createdAt`, filters combine); each row and the detail carry `liveSubscriptions` (count of trial/active/past-due/suspended subscriptions). Create → `inactive`; PATCH bumps `version` |
| `GET /platform/subscription-plans/summary` | `plans.read` | `{totalPlans, activePlans, inactivePlans, liveSubscriptions}` (counts) |
| `POST …/{id}/activate`, `deactivate` | `plans.manage` | Deactivate refused (409) while live subscriptions use the plan |
| `GET /platform/subscriptions`, `GET …/{id}` | `subscriptions.read` | `?status=&planId=&tenantId=&from=&to=&dateField=created\|ends`. `created` (default) filters `createdAt`, newest first; `ends` filters `endDate`, soonest first (renewals due). Status and plan combine; with `tenantId` the clinic's history (≤ 500) is filtered and paged in memory. Rows add `clinicName` and `effectiveStatus`; detail has history |
| `POST /platform/subscriptions` | `subscriptions.manage` | `{tenantId, planId, trial?, startDate?, reason?}` |
| `PATCH …/{id}` | `subscriptions.manage` (+`entitlements.override` for `overrides`) | `{planId?, overrides?, reason}` |
| `POST …/{id}/extend-trial`, `renew`, `mark-past-due`, `suspend`, `cancel` | `subscriptions.manage` | see ENTITLEMENT_POLICY |
| `GET /platform/plan-change-requests`, `GET …/{id}` | `subscriptions.read` | ADR 119. `?status=pending|approved|rejected|cancelled&tenantId=`, newest first. Detail adds the clinic's plan (`currentNow`), usage (`usageNow`) and the requested plan's limits now |
| `POST …/{id}/approve` | `subscriptions.manage` | `{note?}`. Changes the plan (or assigns one when there is none), closes the request, tells the requester in-app. 409 unless pending |
| `POST …/{id}/reject` | `subscriptions.manage` | `{reason}` (3–500, shown to the clinic). 409 unless pending |
| `GET /platform/audit-logs` | `audit.read` | `?from=&to=&tenantId=&actorUid=&action=\|targetType=`, newest first (Super Admin only). Filters combine, except `action` with `targetType` (400: an action names its category) |

**Date ranges** (all three lists): `from` inclusive, `to` exclusive, ISO-8601. A bare date is midnight UTC; the web app sends local-day boundaries as UTC instants (`to` = midnight after the last day). Malformed values or `from ≥ to` → 400. Every filter combination has a composite index in `firebase/firestore.indexes.json`; `platform_list_filters_test.dart` fails if one is missing.

## Tenant (active membership)
`GET /tenants/current/entitlements` (see ENTITLEMENT_POLICY).

Plan page (ADR 119, `plan.manage`; works while the subscription has lapsed, not while the tenant is suspended or closed; see `PLAN_CHANGE_REQUESTS.md`):

| Endpoint | Notes |
|---|---|
| `GET /clinics/current/plan` | Current plan and status, features, limits, usage, the active plans with `direction`, `exceedsLimits`, `losesFeatures`, `isCurrent`, the waiting request and the last 10 requests |
| `POST /clinics/current/plan-change-requests` | `{planId, note?}` → 201. 409 while another request waits or for the current plan; 404 for an unknown or inactive plan |
| `POST /clinics/current/plan-change-requests/{id}/cancel` | Withdraw the clinic's own waiting request (404 for another clinic's) |

## Error codes used
400 `bad_request`, 401 auth codes (Phase 1), 403 `forbidden`/account codes, 404 `not_found`, 409 `conflict` (invalid transition, duplicate, plan in use), 422 `validation_failed` (field issues), 429 `rate_limited`, 503 `unavailable`.
