# Duplicate Detection (Module C)

Candidates are gathered **inside the caller's tenant and branch scope** with equality queries on the exact date of birth, the normalised phone (matched against both phone and alternate phone) and e-mail, then scored by name similarity (Levenshtein, word-order independent). One function (`PatientService.findDuplicates`) serves the check endpoint, registration and the record's duplicate list, so every path gives the same result.

| Level | Rule |
|---|---|
| high | same name (similarity ≥ 0.85) and the same **exact** date of birth; or same phone **and** same address (first line + city, letters and digits only); or same phone/e-mail and similarity ≥ 0.85 |
| medium | **any phone match** (whatever the name: family members often share a phone); an e-mail match; or the same exact date of birth and similarity ≥ 0.6 |

An **estimated** date of birth (only the age was given) never counts as a date match. Since the QA pass of 7 Dec 2026 there is no low level: a shared phone used to be "low" and never blocked, so "Kavitha Rajesh" with Rajesh Kumar's phone and address was registered without review (BUG-2).

`POST /patients/duplicate-check` (body: `fullName`, optional `dateOfBirth` or `ageYears`, `phone`, `email`, `address`) returns matches (id, MRN, name, date of birth and `dateOfBirthEstimated`, **masked** phone, level, reasons: `name_and_birth_date`, `phone`, `phone_and_address`, `email`) and `requiresReview`. `POST /patients` applies the same rules and answers **409 `duplicate_review_required`** when a candidate exists unless the body carries `duplicateReview {decision: "confirmed_distinct", reason, reviewedPatientIds}` covering every candidate. The review is stored in `patient_duplicate_reviews` and the reason is written to the `patient.duplicate_reviewed` audit entry. Clinic Web shows the review dialog again if registration reports candidates the pre-check did not. `GET /patients/{id}/possible-duplicates` lists matches for an existing record.

**Never automatic.** Nothing is merged or linked; a match only asks staff to confirm, with a reason, that this is a different person.

**Merge: not implemented.** A safe merge must re-point every dependent record (history, allergies, medications, documents, consents, links), keep both ids/MRNs, mark the source `merged`, and be audited and reversible; that touches data created in later phases (appointments, billing), so it is deferred (TD-37). The UI offers no merge action.

Limitation: matching starts from an exact birth date, phone or e-mail; two records for the same person with different birth date, phone and e-mail are not found.
