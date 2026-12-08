# Bulk import from CSV

Clinics add many **patients, doctors, staff, services (with prices) and appointment types** at once from a CSV file. Added 8 Dec 2026.

## User workflow (clinic web)

1. On the Patients, Doctors, Staff, Services and charges, or Appointment types list, choose **Import CSV**. The button is shown only with the create permission for that list. The page is `/clinic/import/{kind}`.
2. **Download the template.** It has the header row, a note and an example row; rows whose first cell starts with `#` are never imported. The page also shows a column guide (required columns, allowed values, the clinic's branch codes) and, for doctors and patients, the plan limit.
3. Fill one row per record and save as **CSV UTF-8** (older "CSV (comma delimited)" files from Excel are also read). Lists inside a cell are separated with `;`. Dates are `YYYY-MM-DD`; `DD/MM/YYYY` is also accepted (day first). Amounts are in the clinic currency in major units (`500`, `499.50`, `1,250.50`), never with a symbol.
4. **Upload the file.** Every row is checked on the server exactly as if it were added by hand, but nothing is saved yet. The page shows how many rows are ready and lists the problems by line.
5. **Download rows that need fixing** gives a CSV of those rows with an `importErrors` column. Fix them and import that file directly: the column is ignored.
6. **Import.** Only the rows that passed the check are imported. Patients additionally need the confirmation that every patient (or a minor's guardian) gave consent. A progress bar shows the import. Afterwards the page shows the counts, any rows that failed (for example because the data changed in the meantime or the plan limit was reached), and lets the user download the rows that were not imported.
7. **Recent imports** on the same page lists past imports: when, file, who, imported and not-imported counts, and whether the import finished.

Nothing is ever merged or overwritten: a row creates a new record or is reported.

## What each import accepts

The column lists, help texts and allowed values come from the backend (`GET /imports/{kind}/spec`) and are defined in `backend/lib/features/imports/import_specs.dart`. Summary:

| Kind | Required columns | Other columns | Unique within the file |
|---|---|---|---|
| `patients` | `fullName`, `gender`, `consentGiven` (must be `yes`), `consentMethod`; plus `dateOfBirth` or `ageYears`; plus `phone` or `email` | `branch` (optional when the clinic has one branch), preferred name, blood group, alternate phone, language, contact method, occupation, address columns, guardian columns (`guardianName`, `guardianRelationship`, `guardianPhone`, `guardianVerification`), `consentEvidenceRef` | name + date of birth; name + phone |
| `doctors` | `fullName` (and `registrationNumber` unless the clinic made it optional) | council, speciality, sub-speciality, qualifications, designation, email, phone, gender, date of birth, experience, languages, `consultationFee`, biography, `branches` | registration number |
| `staff` | `fullName`, `email`, `role` | phone, gender, designation, department, joining date, `allBranches`, `branches` | email |
| `services` | `name`, `category`, `price` | description, `taxRule` (name of an active rule), `branches`, `effectiveFrom` | name |
| `appointment-types` | `name`, `durationMinutes` | `bufferMinutes`, `defaultFee`, description, `specialities` | name |

Rules that come from the create services and therefore also apply to imports:

- **Patients:** possible duplicates of existing patients (same name and date of birth, same phone, same email, ...) are **not** imported; they must be reviewed and registered from the Patients screen. A minor needs a guardian, and their consent is the guardian's decision, so the guardian must be verified (`guardianVerification`, which needs the permission to verify guardians). Every imported patient gets an MRN, a seat and a recorded data-processing consent (`collectionMethod` from the file, current consent text version).
- **Doctors:** registration numbers are unique per clinic; a plan's doctor limit applies row by row.
- **Staff:** profiles are created **without a login** (status `inactive`); invitations are sent from the Staff screen as before. Roles follow the usual "who may grant which role" rule.
- **Services:** a name that already exists is reported (change existing prices on the Services screen, which keeps the price history).
- **Appointment types:** names are unique; the scheduling feature must be in the plan.
- Branches are referred to by **code** or **name**; only active branches in the caller's scope are accepted.

Not importable yet (by design for this version): patients' emergency contacts, restricted notes and documents; doctors' per-branch fees and schedules; services' branch-specific prices and doctor fees; sending staff/doctor invitations. See TD-142.

## API

All routes are under `/api/v1`, behind authentication and tenant resolution, and need the **create permission of the kind** (`patients.create`, `doctors.create`, `staff.create`, `service_catalogue.manage`, `appointment_types.manage`). Each row is authorised again by the create service.

| Method | Path | Purpose |
|---|---|---|
| GET | `/imports/{kind}/spec` | Columns (name, required, help, example, allowed values), unique keys, `maxRows` (1000), `chunkSize` (25 for patients, 50 otherwise), usable branches, plan seats (doctors, patients) |
| GET | `/imports/{kind}/template` | The CSV template (`text/csv`, attachment, `no-store`) |
| POST | `/imports/{kind}/check` | Body `{header: [..], rows: [{line, cells: [..]}]}` (1-100 rows). Validates (dry run), writes nothing. Returns `rows: [{line, status: valid\|invalid, errors: [{column, message}]}]` and counts. Rate limit 60/min |
| POST | `/imports` | Body `{kind, fileName, totalRows}`. Starts an import job (201) |
| POST | `/imports/{id}/chunks/{n}` | Same body as check. Imports the rows (sequentially). Returns `rows: [{line, status: created\|failed, id, mrn?, errors}]`. Idempotent per chunk: a repeated request returns the first result with `replayed: true`; a request while the same chunk is still running gets 409. Only the user who started the import may send chunks |
| POST | `/imports/{id}/complete` | Marks the job finished and writes the `import.completed` audit entry (counts only) |
| GET | `/imports?kind=` | Up to 25 recent imports of the kinds the caller may import |
| GET | `/imports/{id}` | One import with its row results |

Header handling: column names match ignoring case, spaces, `_` and `-`; an unknown or repeated column, or a missing required one, rejects the request (422, field `header`). `importErrors` and empty header cells are ignored. A leading apostrophe before `=`, `+`, `-` or `@` (added by spreadsheets and by our own reports against formula injection) is removed.

## Design decisions

- **One rule set.** Every create service gained a `dryRun` flag that runs all checks (fields, permission, branch scope, uniqueness, duplicates) and stops before writing. Check and import both go through the same service call; the import layer only converts CSV cells into the create request body.
- **Chunks from the browser.** The client parses the file (shared RFC 4180 parser in `packages/utilities/lib/src/csv.dart`) and sends small chunks, so no request comes near the API or Cloud Run timeouts and a 1000-row file shows real progress. Repeats across chunks are caught by the client using the spec's unique keys; the server checks within each chunk and against existing records.
- **Exactly once per chunk.** `import_chunks/{importId}_{n}` is created before the rows are processed (does-not-exist precondition), so a retry cannot import a chunk twice. Patient rows also carry an idempotency key `imp-{importId}-{line}`, so even a chunk taken over after a crash (older than 10 minutes) does not create a second patient or MRN.
- **No personal data at rest.** Job and chunk documents hold counts, line numbers, record ids and messages; never names, phones or other cell values. The file itself is never uploaded or stored.
- **Audit.** Each created record has its usual audit entry; the job adds `import.completed` with the counts.

## Tests

- `backend/test/features/imports/import_test.dart`: template and spec, permissions, header rules, check without writes, doctor import with fees/branches/qualifications and audit, chunk replay and ownership, plan limits, patient consent / minors / guardians / day-first dates / age / duplicates, staff, services (prices, tax rules, existing names), appointment types.
- `packages/utilities/test/csv_test.dart`: parser and writer.
- `apps/clinic_web/test/imports_test.dart`: file reading, cross-file duplicates, error report round trip, list-screen button and permission, template download, check → review → import → report, patient consent confirmation, server-rejected header, wrong file type.
