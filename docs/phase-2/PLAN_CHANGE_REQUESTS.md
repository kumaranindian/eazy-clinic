# Plan change requests (ADR 119)

Status: implemented and tested on branch `feature/clinic-provisioned-login`
(12 Dec 2026). Not deployed.

## Why

Clinic web had no plan screen (IMPLEMENTATION_PROGRESS: "Upgrade link on the
plan card: not built"). A clinic owner could see plan usage on the overview
but had no way to ask for more doctors, branches or features, or to move to a
cheaper plan. Plans are commercial agreements and there is no online payment
for subscriptions yet, so a clinic never changes its own plan: it asks, and the
platform team decides.

## Flow

```
Clinic web: Plan page (/clinic/plan)          plan.manage (owner, clinic admin)
  GET  /clinics/current/plan                  current plan, usage, active plans,
                                              waiting request, recent requests
  POST /clinics/current/plan-change-requests  {planId, note?} → 201 pending
  POST /clinics/current/plan-change-requests/{id}/cancel     withdraw own request
        │
        ▼  plan_change_requests/{id} (status pending)
        │  tenants/{t}.planChangeRequestId = id   (same transaction: one at a time)
        ▼
Platform: Plan requests (/platform/plan-requests)
  GET  /platform/plan-change-requests[?status&tenantId]   platform.subscriptions.read
  GET  /platform/plan-change-requests/{id}    + plan and usage as they are now
  POST /platform/plan-change-requests/{id}/approve {note?} platform.subscriptions.manage
        → SubscriptionService.changePlan (audited, new subscription document)
          or assign (no / cancelled subscription)
  POST /platform/plan-change-requests/{id}/reject {reason} (required, shown to clinic)
        │
        ▼
In-app notice to the person who asked ("Plan change approved" / "not approved",
no prices), through the clinic's NotificationHub (category plan_change_decided).
```

## Rules

* **Only the platform changes a plan.** The clinic routes only create, read and
  withdraw requests. Approval runs the existing audited plan change; nothing
  else can change `tenants.subscriptionId` from the clinic side.
* **Tenant from the membership.** The clinic routes use the normal tenant
  context (`X-Tenant-Id` only selects among the caller's own memberships). A
  clinic can never read, withdraw or see another clinic's requests (404).
* **Permission `plan.manage`.** New clinic permission; the owner always has it
  and the clinic admin has it by default. Other roles do not, and a clinic can
  grant or remove it per role on Roles & access.
* **Works while the subscription has lapsed.** The three clinic routes accept
  an expired, cancelled, suspended or past-due *subscription*
  (`subscriptionExempt`), so a blocked clinic can still ask for a plan. A
  suspended, closed or provisioning *tenant* stays blocked. The clinic shell
  shows the Plan page instead of the restriction page at `/clinic/plan`, and
  the restriction page links to it.
* **One waiting request per clinic.** `tenants.planChangeRequestId` is read and
  written in the same transaction as the request; a second request answers 409.
  Approve, reject and withdraw clear it.
* **Upgrade or downgrade** is decided on the monthly-equivalent price (yearly ÷
  12). Equal price is a "change".
* **Warnings, not blocks.** If the clinic already uses more than the target plan
  allows (`exceedsLimits`) or would lose features (`losesFeatures`), both sides
  see it. Approving removes nothing; new records of that kind are refused by the
  existing limit checks until usage is within the limit.
* **No payment, no renewal.** Approving changes price, limits and features and
  keeps the subscription's status and dates (ADR 021 change-plan semantics). An
  expired clinic still needs a renewal; payment is arranged by the platform
  team. Both screens say so.
* **Decided once.** Approve / reject / withdraw only work on a pending request
  (409 afterwards). Approve is safe to retry: if the plan was already applied
  (an earlier attempt failed after the change, or an administrator changed it
  by hand), it only closes the request.
* **Audit.** `plan_change.requested`, `plan_change.approved`,
  `plan_change.rejected`, `plan_change.cancelled` in `platform_audit_logs`,
  plus `subscription.plan_changed` from the change itself.

## Data

`plan_change_requests/{requestId}` (platform-level, backend-only like every
collection): `requestId`, `tenantId`, `clinicName`, `status` (pending,
approved, rejected, cancelled), `direction` (upgrade, downgrade, change),
`from{subscriptionId, planId, name, version, billingInterval, priceMinor,
currency, status}` (null without a plan), `to{planId, name, version,
billingInterval, priceMinor, currency}`, `note?`, `usage{limitKey: count}` and
`exceedsLimits[]`, `losesFeatures[]` at the time of the request,
`requestedBy`, `requestedByRole`, `requestedByName`, `requestedByEmail`,
`createdAt`, `updatedAt`, `decidedBy?`, `decidedByRole?`, `decidedAt?`,
`decisionNote?`, `resultSubscriptionId?`. Requests are never deleted.

`tenants/{tenantId}.planChangeRequestId`: the waiting request, or null.

Indexes (`firebase/firestore.indexes.json`, checked by
`platform_list_filters_test.dart`): `status`, `tenantId`, `status + tenantId`,
each with `createdAt` descending.

## Screens

* Clinic web **Plan** (Administration, `plan.manage`): current plan with price,
  status, end date and usage bars; the waiting request with Withdraw; other
  active plans as cards (price, limits, features, Upgrade / Downgrade chip,
  warnings, Request button, off while a request waits); request history with
  the platform's note. The overview's plan card links here ("Change plan").
* Platform **Plan requests** (`platform.subscriptions.read`): filterable list
  (status, tenant), detail with the plan and usage now against the requested
  plan, the clinic's message, and Approve (optional note) / Reject (reason)
  for `platform.subscriptions.manage`. The platform dashboard shows how many
  are waiting.

## Tests

* Backend `test/features/platform/plan_change_request_test.dart` (11): plan
  page content and warnings, one request at a time, approve (plan applied,
  pointer cleared, notice, audit), reject with reason and re-request, withdraw
  and cross-clinic isolation, role permissions, support admin read-only, bad
  input, lapsed subscription allowed and suspended tenant blocked, approve
  retry, price comparison. Index coverage in `platform_list_filters_test.dart`.
* Clinic web `test/plan_page_test.dart` (10): plan page, request with note,
  withdraw and disabled buttons, rejected note, no entry without
  `plan.manage`, lapsed clinic reaches the page, platform list, approve,
  reject needs a reason, support admin cannot decide.

## Limits

* The platform team is not e-mailed about new requests; they see the count on
  the platform dashboard and the Plan requests list.
* The clinic sees only active plans; there is no private or per-country plan
  catalogue yet.
* No self-service payment or proration for subscriptions (Razorpay for
  subscriptions is not built).
