import 'package:api_contracts/api_contracts.dart';
import 'package:common_models/common_models.dart';

import '../billing/catalogue_service.dart' show serviceCategories;
import '../clinic/doctors/doctor_service.dart' show genders;
import '../patients/consent_service.dart' show ConsentCatalog, consentMethods;
import '../patients/patient_service.dart'
    show bloodGroups, contactMethods, patientGenders;

/// What can be imported in bulk from a CSV file. Each kind maps a row to the
/// body of the existing create endpoint, so validation, permissions, plan
/// limits, duplicate rules and audit stay in one place (the create service).
enum ImportKind {
  patients(
    'patients',
    'patient',
    ClinicPermission.patientsCreate,
    // registration runs duplicate searches and a numbered (MRN) transaction
    chunkSize: 25,
  ),
  doctors('doctors', 'doctor', ClinicPermission.doctorsCreate),
  staff('staff', 'staff member', ClinicPermission.staffCreate),
  services('services', 'service', ClinicPermission.serviceCatalogueManage),
  appointmentTypes(
    'appointment-types',
    'appointment type',
    ClinicPermission.appointmentTypesManage,
  );

  const ImportKind(
    this.wireName,
    this.noun,
    this.permission, {
    this.chunkSize = 50,
  });

  final String wireName;
  final String noun;

  /// The create permission of the target records; importing needs it.
  final String permission;

  /// Rows the client sends per request (keeps each request short).
  final int chunkSize;

  static ImportKind? tryParse(String? v) {
    for (final k in values) {
      if (k.wireName == v) return k;
    }
    return null;
  }
}

/// Rows per file. Larger lists should be split into several files.
const int maxImportRows = 1000;

/// Rows per check/import request (the client uses [ImportKind.chunkSize]).
const int maxImportChunkRows = 100;

/// A column the client may append to a file it re-imports (the downloaded
/// error report); it is ignored.
const String importErrorsColumn = 'importErrors';

/// One column of an import template.
class ImportColumn {
  const ImportColumn(
    this.name,
    this.help, {
    this.required = false,
    this.example = '',
    this.values = const [],
  });

  final String name;
  final String help;

  /// The column must be present in the file (values are checked per row).
  final bool required;
  final String example;

  /// Allowed values, when the column is a choice.
  final List<String> values;

  Map<String, Object?> toJson() => {
    'name': name,
    'required': required,
    'help': help,
    'example': example,
    if (values.isNotEmpty) 'values': values,
  };
}

/// A branch a row may refer to (by code or by name).
class ImportBranch {
  const ImportBranch(this.id, this.code, this.name);
  final String id;
  final String code;
  final String name;
}

/// Tenant data the row converters need, loaded once per request.
class ImportEnv {
  ImportEnv({
    required this.branches,
    required this.currencyExponent,
    this.taxRules = const {},
  });

  /// Active branches inside the caller's scope.
  final List<ImportBranch> branches;
  final int currencyExponent;

  /// Active tax rules: lower-case name → id.
  final Map<String, String> taxRules;

  ImportBranch? branch(String ref) {
    final k = ref.trim().toLowerCase();
    for (final b in branches) {
      if (b.code.toLowerCase() == k) return b;
    }
    for (final b in branches) {
      if (b.name.trim().toLowerCase() == k) return b;
    }
    return null;
  }

  /// Example branch reference for the template.
  String get exampleBranch => branches.isEmpty ? 'MAIN' : branches.first.code;
}

/// Reads one CSV row by column name and converts cells to API values.
/// Conversion problems are collected as issues keyed by column name.
class ImportRow {
  ImportRow(this.line, this._cells);

  final int line;
  final Map<String, String> _cells;
  final List<FieldIssue> issues = [];

  void issue(String column, String code, String message) =>
      issues.add(FieldIssue(field: column, code: code, message: message));

  bool hasIssue(String column) => issues.any((i) => i.field == column);

  /// The trimmed cell, or null when empty. An apostrophe that a spreadsheet
  /// (or our own error report) put before `=`, `+`, `-` or `@` is removed.
  String? text(String column) {
    var v = _cells[column]?.trim();
    if (v == null || v.isEmpty) return null;
    if (v.length > 1 && v[0] == "'" && '=+-@'.contains(v[1])) {
      v = v.substring(1);
    }
    return v;
  }

  int? integer(String column, {required int min, required int max}) {
    final v = text(column);
    if (v == null) return null;
    final n = int.tryParse(v.replaceAll(RegExp(r'\.0+$'), ''));
    if (n == null || n < min || n > max) {
      issue(column, 'out_of_range', 'Enter a whole number from $min to $max.');
      return null;
    }
    return n;
  }

  /// An amount in major units (`500`, `499.50`, `1,500.00`) as minor units.
  int? money(String column, int exponent) {
    final v = text(column)?.replaceAll(' ', '');
    if (v == null) return null;
    final grouped = RegExp(r'^\d{1,3}(,\d{3})+(\.\d+)?$').hasMatch(v);
    final plain = v.replaceAll(grouped ? ',' : '', '');
    final m = RegExp(r'^(\d{1,9})(?:\.(\d+))?$').firstMatch(plain);
    if (m == null || (m.group(2)?.length ?? 0) > exponent) {
      issue(
        column,
        'invalid_amount',
        exponent == 0
            ? 'Enter a whole amount, for example 500.'
            : 'Enter an amount such as 500 or 499.50 (no currency symbol).',
      );
      return null;
    }
    final frac = (m.group(2) ?? '').padRight(exponent, '0');
    return int.parse(m.group(1)!) * _pow10(exponent) +
        (frac.isEmpty ? 0 : int.parse(frac));
  }

  static int _pow10(int e) {
    var r = 1;
    for (var i = 0; i < e; i++) {
      r *= 10;
    }
    return r;
  }

  bool? yesNo(String column) {
    final v = text(column)?.toLowerCase();
    if (v == null) return null;
    if (const {'yes', 'y', 'true', '1'}.contains(v)) return true;
    if (const {'no', 'n', 'false', '0'}.contains(v)) return false;
    issue(column, 'invalid_value', 'Enter yes or no.');
    return null;
  }

  /// Values separated by `;` (empty entries dropped).
  List<String>? list(String column) {
    final v = text(column);
    if (v == null) return null;
    return [
      for (final p in v.split(';'))
        if (p.trim().isNotEmpty) p.trim(),
    ];
  }

  /// A date as `YYYY-MM-DD`. Also accepts `DD/MM/YYYY`, `DD-MM-YYYY` and
  /// `DD.MM.YYYY` (day first, as spreadsheets in India and the UAE show).
  String? date(String column) {
    final v = text(column);
    if (v == null) return null;
    int? y;
    int? mo;
    int? d;
    final iso = RegExp(r'^(\d{4})-(\d{1,2})-(\d{1,2})$').firstMatch(v);
    final dmy = RegExp(
      r'^(\d{1,2})[/.\-](\d{1,2})[/.\-](\d{4})$',
    ).firstMatch(v);
    if (iso != null) {
      y = int.parse(iso.group(1)!);
      mo = int.parse(iso.group(2)!);
      d = int.parse(iso.group(3)!);
    } else if (dmy != null) {
      d = int.parse(dmy.group(1)!);
      mo = int.parse(dmy.group(2)!);
      y = int.parse(dmy.group(3)!);
    }
    final ok =
        y != null &&
        mo != null &&
        d != null &&
        mo >= 1 &&
        mo <= 12 &&
        d >= 1 &&
        DateTime.utc(y, mo, d).month == mo;
    if (!ok) {
      issue(column, 'invalid_date', 'Enter the date as YYYY-MM-DD.');
      return null;
    }
    return '${y.toString().padLeft(4, '0')}-'
        '${mo.toString().padLeft(2, '0')}-${d.toString().padLeft(2, '0')}';
  }

  /// One of [values], matched without regard to case, spaces or hyphens
  /// ("In person signed" → `in_person_signed`, "a+" → `A+`).
  String? choice(String column, List<String> values) {
    final v = text(column);
    if (v == null) return null;
    String norm(String s) =>
        s.trim().toLowerCase().replaceAll(RegExp(r'[\s\-]+'), '_');
    for (final x in values) {
      if (norm(x) == norm(v)) return x;
    }
    issue(column, 'invalid_value', 'Use one of: ${values.join(', ')}.');
    return null;
  }

  /// Branch ids for codes or names separated by `;`.
  List<String>? branchIds(String column, ImportEnv env) {
    final refs = list(column);
    if (refs == null) return null;
    final ids = <String>[];
    for (final r in refs) {
      final b = env.branch(r);
      if (b == null) {
        issue(
          column,
          'unknown_branch',
          'No active branch "$r" that you can use. Use a branch code or name.',
        );
        return null;
      }
      if (!ids.contains(b.id)) ids.add(b.id);
    }
    return ids;
  }
}

/// How one kind is imported: its columns, its in-file uniqueness keys and
/// the conversion of a row to a create-request body.
class ImportSpec {
  const ImportSpec({
    required this.kind,
    required this.columns,
    required this.build,
    this.uniqueKeys = const [],
    this.fieldColumns = const {},
  });

  final ImportKind kind;
  final List<ImportColumn> columns;

  /// Column sets that must not repeat within a file (compared ignoring case
  /// and spaces; rows with an empty key column are not compared).
  final List<List<String>> uniqueKeys;

  /// API field → column, for issues the create service reports.
  final Map<String, String> fieldColumns;
  final Map<String, Object?> Function(ImportRow row, ImportEnv env) build;

  List<String> get names => [for (final c in columns) c.name];

  String columnFor(String field) {
    if (fieldColumns.containsKey(field)) return fieldColumns[field]!;
    if (names.contains(field)) return field;
    final head = field.split('.').first;
    return fieldColumns[head] ?? (names.contains(head) ? head : '');
  }

  Map<String, Object?> toJson(ImportEnv env) => {
    'kind': kind.wireName,
    'columns': [for (final c in columns) c.toJson()],
    'uniqueKeys': uniqueKeys,
    'maxRows': maxImportRows,
    'chunkSize': kind.chunkSize,
    'listSeparator': ';',
    'dateFormat': 'YYYY-MM-DD',
    'branches': [
      for (final b in env.branches) {'code': b.code, 'name': b.name},
    ],
  };

  static ImportSpec of(ImportKind kind) => switch (kind) {
    ImportKind.patients => _patients,
    ImportKind.doctors => _doctors,
    ImportKind.staff => _staff,
    ImportKind.services => _services,
    ImportKind.appointmentTypes => _types,
  };
}

const String _branchHelp =
    'Branch code or name. May be left empty when the clinic has one branch.';
const String _branchesHelp =
    'Branch codes or names, separated by ";" (for example MAIN;NORTH).';

void _put(Map<String, Object?> m, String k, Object? v) {
  if (v != null) m[k] = v;
}

/// The single usable branch when the column is empty, or the named one.
String? _oneBranch(ImportRow r, ImportEnv env, String column) {
  final ref = r.text(column);
  if (ref == null) {
    if (env.branches.length == 1) return env.branches.single.id;
    r.issue(
      column,
      'required',
      'Enter the branch (code or name): the clinic has several.',
    );
    return null;
  }
  final b = env.branch(ref);
  if (b == null) {
    r.issue(
      column,
      'unknown_branch',
      'No active branch "$ref" that you can use. Use a branch code or name.',
    );
  }
  return b?.id;
}

const List<String> _guardianMethods = [
  'government_id_sighted',
  'birth_certificate_sighted',
  'court_order_sighted',
  'other_document_sighted',
];

final ImportSpec _patients = ImportSpec(
  kind: ImportKind.patients,
  columns: const [
    ImportColumn(
      'fullName',
      'Full name, 2-100 characters.',
      required: true,
      example: 'Asha Verma',
    ),
    ImportColumn(
      'dateOfBirth',
      'Date of birth (YYYY-MM-DD). Leave empty and fill ageYears if unknown.',
      example: '1988-04-12',
    ),
    ImportColumn(
      'ageYears',
      'Age in years, only when the date of birth is not known.',
    ),
    ImportColumn(
      'gender',
      'Gender.',
      required: true,
      example: 'female',
      values: patientGenders,
    ),
    ImportColumn(
      'phone',
      'Mobile or landline. Without a + country code it is read as a number '
          "of the clinic's country. Phone or email is required.",
      example: '9876543210',
    ),
    ImportColumn(
      'email',
      'Email address. Phone or email is required.',
      example: 'asha.verma@example.com',
    ),
    ImportColumn('branch', _branchHelp, example: 'MAIN'),
    ImportColumn('preferredName', 'Name the patient likes to be called.'),
    ImportColumn('bloodGroup', 'Blood group.', values: bloodGroups),
    ImportColumn('alternatePhone', 'Second phone number.'),
    ImportColumn('preferredLanguage', 'Language code such as en, hi or ta.'),
    ImportColumn(
      'preferredContactMethod',
      'How to contact the patient.',
      values: contactMethods,
    ),
    ImportColumn('occupation', 'Occupation.'),
    ImportColumn('addressLine1', 'Address, first line.', example: '12 MG Road'),
    ImportColumn('addressLine2', 'Address, second line.'),
    ImportColumn('city', 'City.', example: 'Pune'),
    ImportColumn('state', 'State or emirate.', example: 'Maharashtra'),
    ImportColumn('postalCode', 'PIN or postal code.', example: '411001'),
    ImportColumn('country', 'Country of the address.', example: 'India'),
    ImportColumn(
      'guardianName',
      'Guardian of a minor (required for patients under the minor age).',
    ),
    ImportColumn('guardianRelationship', 'Guardian relationship, e.g. Mother.'),
    ImportColumn('guardianPhone', "Guardian's phone number."),
    ImportColumn(
      'guardianVerification',
      "How the guardian's identity was verified (needed for a minor's "
          'consent).',
      values: _guardianMethods,
    ),
    ImportColumn(
      'consentGiven',
      'Enter yes only if the patient (or guardian of a minor) has agreed '
          'to the clinic processing their data. Rows without consent are not '
          'imported.',
      required: true,
      example: 'yes',
    ),
    ImportColumn(
      'consentMethod',
      'How consent was collected.',
      required: true,
      example: 'in_person_signed',
      values: consentMethods,
    ),
    ImportColumn(
      'consentEvidenceRef',
      'Reference to the signed form or recording, if any.',
    ),
  ],
  uniqueKeys: const [
    ['fullName', 'dateOfBirth'],
    ['fullName', 'phone'],
  ],
  fieldColumns: const {
    'branchId': 'branch',
    'address.line1': 'addressLine1',
    'address.line2': 'addressLine2',
    'address.city': 'city',
    'address.state': 'state',
    'address.postalCode': 'postalCode',
    'address.country': 'country',
    'guardian.name': 'guardianName',
    'guardian.relationship': 'guardianRelationship',
    'guardian.phone': 'guardianPhone',
    'guardian.verificationMethod': 'guardianVerification',
    'guardian': 'guardianName',
    'consent.collectionMethod': 'consentMethod',
    'consent.evidenceRef': 'consentEvidenceRef',
    'consent.granted': 'consentGiven',
    'consent.grantedBy': 'guardianName',
    'consent': 'consentGiven',
  },
  build: (r, env) {
    final b = <String, Object?>{};
    _put(b, 'branchId', _oneBranch(r, env, 'branch'));
    _put(b, 'fullName', r.text('fullName'));
    _put(b, 'preferredName', r.text('preferredName'));
    _put(b, 'dateOfBirth', r.date('dateOfBirth'));
    _put(b, 'ageYears', r.integer('ageYears', min: 0, max: 125));
    _put(b, 'gender', r.choice('gender', patientGenders));
    _put(b, 'bloodGroup', r.choice('bloodGroup', bloodGroups));
    _put(b, 'phone', r.text('phone'));
    _put(b, 'alternatePhone', r.text('alternatePhone'));
    _put(b, 'email', r.text('email'));
    _put(b, 'preferredLanguage', r.text('preferredLanguage'));
    _put(
      b,
      'preferredContactMethod',
      r.choice('preferredContactMethod', contactMethods),
    );
    _put(b, 'occupation', r.text('occupation'));
    final address = <String, Object?>{};
    _put(address, 'line1', r.text('addressLine1'));
    _put(address, 'line2', r.text('addressLine2'));
    _put(address, 'city', r.text('city'));
    _put(address, 'state', r.text('state'));
    _put(address, 'postalCode', r.text('postalCode'));
    _put(address, 'country', r.text('country'));
    if (address.isNotEmpty) b['address'] = address;
    final guardian = <String, Object?>{};
    _put(guardian, 'name', r.text('guardianName'));
    _put(guardian, 'relationship', r.text('guardianRelationship'));
    _put(guardian, 'phone', r.text('guardianPhone'));
    _put(
      guardian,
      'verificationMethod',
      r.choice('guardianVerification', _guardianMethods),
    );
    if (guardian.isNotEmpty) b['guardian'] = guardian;
    final given = r.yesNo('consentGiven');
    if (given != true && !r.hasIssue('consentGiven')) {
      r.issue(
        'consentGiven',
        'consent_required',
        'Only patients who have given consent can be imported: enter yes.',
      );
    }
    final consent = <String, Object?>{
      'granted': true,
      'textVersion': ConsentCatalog.version,
      // a minor's consent is the guardian's decision; an adult's their own
      'grantedBy': {'type': guardian.isEmpty ? 'patient' : 'guardian'},
    };
    _put(
      consent,
      'collectionMethod',
      r.choice('consentMethod', consentMethods),
    );
    _put(consent, 'evidenceRef', r.text('consentEvidenceRef'));
    b['consent'] = consent;
    return b;
  },
);

final ImportSpec _doctors = ImportSpec(
  kind: ImportKind.doctors,
  columns: const [
    ImportColumn(
      'fullName',
      'Full name, 2-100 characters.',
      required: true,
      example: 'Dr Ravi Kumar',
    ),
    ImportColumn(
      'registrationNumber',
      'Medical registration number (required unless the clinic settings '
          'make it optional). Must be unique.',
      example: 'MH/2012/45678',
    ),
    ImportColumn(
      'registrationCouncil',
      'Council that issued the registration.',
      example: 'Maharashtra Medical Council',
    ),
    ImportColumn('specialty', 'Main speciality.', example: 'General Medicine'),
    ImportColumn('subSpecialty', 'Sub-speciality.'),
    ImportColumn(
      'qualifications',
      'Qualifications separated by ";".',
      example: 'MBBS;MD',
    ),
    ImportColumn(
      'designation',
      'Designation, e.g. Consultant.',
      example: 'Consultant',
    ),
    ImportColumn('email', 'Email address.', example: 'ravi.kumar@example.com'),
    ImportColumn('phone', 'Phone number.', example: '9876501234'),
    ImportColumn('gender', 'Gender.', values: genders),
    ImportColumn('dateOfBirth', 'Date of birth (YYYY-MM-DD).'),
    ImportColumn('yearsOfExperience', 'Whole years, 0-70.', example: '10'),
    ImportColumn(
      'languages',
      'Languages separated by ";".',
      example: 'English;Hindi',
    ),
    ImportColumn(
      'consultationFee',
      'Default consultation fee in the clinic currency, e.g. 500 or 499.50.',
      example: '500',
    ),
    ImportColumn('biography', 'Short biography, up to 1000 characters.'),
    ImportColumn('branches', _branchesHelp, example: 'MAIN'),
  ],
  uniqueKeys: const [
    ['registrationNumber'],
  ],
  fieldColumns: const {
    'consultationFeeMinor': 'consultationFee',
    'branchIds': 'branches',
  },
  build: (r, env) {
    final b = <String, Object?>{};
    _put(b, 'fullName', r.text('fullName'));
    _put(b, 'registrationNumber', r.text('registrationNumber'));
    _put(b, 'registrationCouncil', r.text('registrationCouncil'));
    _put(b, 'specialty', r.text('specialty'));
    _put(b, 'subSpecialty', r.text('subSpecialty'));
    _put(b, 'qualifications', r.list('qualifications'));
    _put(b, 'designation', r.text('designation'));
    _put(b, 'email', r.text('email'));
    _put(b, 'phone', r.text('phone'));
    _put(b, 'gender', r.choice('gender', genders));
    _put(b, 'dateOfBirth', r.date('dateOfBirth'));
    _put(
      b,
      'yearsOfExperience',
      r.integer('yearsOfExperience', min: 0, max: 70),
    );
    _put(b, 'languages', r.list('languages'));
    _put(
      b,
      'consultationFeeMinor',
      r.money('consultationFee', env.currencyExponent),
    );
    _put(b, 'biography', r.text('biography'));
    _put(b, 'branchIds', r.branchIds('branches', env));
    return b;
  },
);

List<String> get _roles => [
  for (final r in ClinicRolePolicy.assignable) r.wireName,
];

final ImportSpec _staff = ImportSpec(
  kind: ImportKind.staff,
  columns: [
    const ImportColumn(
      'fullName',
      'Full name, 2-100 characters.',
      required: true,
      example: 'Meena Iyer',
    ),
    const ImportColumn(
      'email',
      'Work email. Must be unique; the invitation to sign in is sent here.',
      required: true,
      example: 'meena.iyer@example.com',
    ),
    ImportColumn(
      'role',
      'Role in the clinic.',
      required: true,
      example: 'receptionist',
      values: _roles,
    ),
    const ImportColumn('phone', 'Phone number.', example: '9876512345'),
    ImportColumn('gender', 'Gender.', values: genders),
    const ImportColumn('designation', 'Job title.', example: 'Front desk'),
    const ImportColumn('department', 'Department.'),
    const ImportColumn(
      'joiningDate',
      'Joining date (YYYY-MM-DD).',
      example: '2024-06-01',
    ),
    const ImportColumn(
      'allBranches',
      'yes to give access to every branch (only if you have it yourself).',
      example: 'no',
    ),
    const ImportColumn(
      'branches',
      '$_branchesHelp Needed unless allBranches is yes.',
      example: 'MAIN',
    ),
  ],
  uniqueKeys: const [
    ['email'],
  ],
  fieldColumns: const {'branchIds': 'branches'},
  build: (r, env) {
    final b = <String, Object?>{};
    _put(b, 'fullName', r.text('fullName'));
    _put(b, 'email', r.text('email'));
    _put(b, 'role', r.choice('role', _roles));
    _put(b, 'phone', r.text('phone'));
    _put(b, 'gender', r.choice('gender', genders));
    _put(b, 'designation', r.text('designation'));
    _put(b, 'department', r.text('department'));
    _put(b, 'joiningDate', r.date('joiningDate'));
    _put(b, 'allBranches', r.yesNo('allBranches'));
    _put(b, 'branchIds', r.branchIds('branches', env));
    return b;
  },
);

final ImportSpec _services = ImportSpec(
  kind: ImportKind.services,
  columns: const [
    ImportColumn(
      'name',
      'Service name, 2-120 characters. Must be unique.',
      required: true,
      example: 'General consultation',
    ),
    ImportColumn(
      'category',
      'Kind of charge.',
      required: true,
      example: 'consultation',
      values: serviceCategories,
    ),
    ImportColumn(
      'price',
      'Price in the clinic currency, e.g. 500 or 499.50 (no symbol).',
      required: true,
      example: '500',
    ),
    ImportColumn('description', 'Description, up to 500 characters.'),
    ImportColumn(
      'taxRule',
      'Name of an active tax rule (Billing → Tax rules). Empty for none.',
    ),
    ImportColumn(
      'branches',
      'Limit the service to these branches (codes or names separated by '
          '";"). Empty for all branches.',
    ),
    ImportColumn(
      'effectiveFrom',
      'First day the price applies (YYYY-MM-DD). Empty for today.',
    ),
  ],
  uniqueKeys: const [
    ['name'],
  ],
  fieldColumns: const {
    'amountMinor': 'price',
    'taxRuleId': 'taxRule',
    'branchIds': 'branches',
  },
  build: (r, env) {
    final b = <String, Object?>{};
    _put(b, 'name', r.text('name'));
    _put(b, 'category', r.choice('category', serviceCategories));
    _put(b, 'amountMinor', r.money('price', env.currencyExponent));
    _put(b, 'description', r.text('description'));
    final rule = r.text('taxRule');
    if (rule != null) {
      final id = env.taxRules[rule.toLowerCase()];
      if (id == null) {
        r.issue('taxRule', 'unknown_tax_rule', 'No active tax rule "$rule".');
      } else {
        b['taxRuleId'] = id;
      }
    }
    _put(b, 'branchIds', r.branchIds('branches', env));
    _put(b, 'effectiveFrom', r.date('effectiveFrom'));
    return b;
  },
);

final ImportSpec _types = ImportSpec(
  kind: ImportKind.appointmentTypes,
  columns: const [
    ImportColumn(
      'name',
      'Type name, 2-60 characters. Must be unique.',
      required: true,
      example: 'General consultation',
    ),
    ImportColumn(
      'durationMinutes',
      'Length of the visit, 5-240 minutes.',
      required: true,
      example: '15',
    ),
    ImportColumn(
      'bufferMinutes',
      'Gap after the visit, 0-120 minutes.',
      example: '5',
    ),
    ImportColumn(
      'defaultFee',
      'Default fee in the clinic currency, e.g. 500. Empty for none.',
      example: '500',
    ),
    ImportColumn('description', 'Description, up to 300 characters.'),
    ImportColumn(
      'specialities',
      'Specialities this type is for, separated by ";". Empty for all.',
    ),
  ],
  uniqueKeys: const [
    ['name'],
  ],
  fieldColumns: const {'defaultFeeMinor': 'defaultFee'},
  build: (r, env) {
    final b = <String, Object?>{};
    _put(b, 'name', r.text('name'));
    _put(b, 'durationMinutes', r.integer('durationMinutes', min: 5, max: 240));
    _put(b, 'bufferMinutes', r.integer('bufferMinutes', min: 0, max: 120));
    _put(b, 'defaultFeeMinor', r.money('defaultFee', env.currencyExponent));
    _put(b, 'description', r.text('description'));
    _put(b, 'specialities', r.list('specialities'));
    return b;
  },
);
