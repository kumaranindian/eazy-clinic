# Patient Account Linking

1. **Clinic identifies the person.** Staff with `patients.link_account` call `POST /patients/{id}/link-account` with a `verificationMethod` (`government_id_sighted`, `other_document_sighted`, `known_patient_in_person`) and `identityConfirmed: true`. The patient must be active, unlinked, and — for a minor — have a **verified guardian**.
2. The server returns a one-time code `ECL-XXXX-XXXX-XXXX` (60 bits, shown once). Only its SHA-256 is stored (`tenants/{t}/patient_link_codes`), valid 24 h; issuing a new code revokes earlier pending codes.
3. **The account holder claims it:** `POST /patient-accounts/me/link-clinic-record {code[, forAccountId]}` — requires a patient account and a **verified e-mail**; rate limited (10/h per user). The code is found by a collection-group lookup on `codeHash`; every failure (unknown, malformed, expired, used, replaced) returns the same message.
4. In one transaction: the code is marked used, the record gets `patientAccountId`, an identity link, the global pointer and the account holder's **`account_linking` consent** are created, and audit entries are written. The response contains no demographics or clinical data.
5. One account ↔ one record per clinic; a record can have one account. A dependent is claimed by its guardian (`forAccountId`), only with a code issued for a minor record with a verified guardian, and only for a dependent that guardian created.

**Unlinking:** clinic (`POST /patients/{id}/unlink-account` with a reason) or the account holder / their guardian (`POST /patient-accounts/me/clinic-links/{linkId}/unlink`). The record is kept; both pointers become `unlinked`; audited.

**What never links:** matching phone, e-mail or name; a code for another person's record; an unverified e-mail; someone else's dependent.

## Update: clinic-provisioned app access (ADR 117, 12 Dec 2026)
The usual way a patient gets the app is now **app access** given by the clinic with the e-mail on the record (`POST /patients/{id}/app-access`, permission `patients.link_account`; adults with an e-mail only, one login per record at a clinic). For a new login the patient account is created and the record linked at the patient's first verified sign-in; an existing login must accept in the app (`/me/patient-invitations`). Linking uses the same `linkOps` as the desk code (consent decision, audit `patient.account_linked`, `method: clinic_provisioned`). The desk link code remains for special cases (e.g. a guardian). Patient self sign-up is off (`POST /patient-accounts` → 403).
