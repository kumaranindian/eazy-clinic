import 'package:api_contracts/api_contracts.dart';
import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:flutter/material.dart';

import '../app_shell_test.dart' show buildApp;
import 'fake_auth.dart';
import 'fake_repo.dart';

/// A clinic owner who may open every side-panel entry.
final allClinicPermissions = [
  ClinicPermission.clinicView,
  ClinicPermission.clinicUpdate,
  ClinicPermission.patientsView,
  ClinicPermission.patientsCreate,
  ClinicPermission.appointmentsView,
  ClinicPermission.appointmentsBook,
  ClinicPermission.appointmentsManage,
  ClinicPermission.appointmentsCheckIn,
  ClinicPermission.queueView,
  ClinicPermission.labDashboardView,
  ClinicPermission.labOrdersView,
  ClinicPermission.labTestsView,
  ClinicPermission.labExternalManage,
  ClinicPermission.billingView,
  ClinicPermission.paymentView,
  ClinicPermission.expenseView,
  ClinicPermission.financeReportsView,
  ClinicPermission.reportsView,
  ClinicPermission.doctorsView,
  ClinicPermission.staffView,
  ClinicPermission.staffInvite,
  ClinicPermission.availabilityView,
  ClinicPermission.appointmentTypesView,
  ClinicPermission.branchesView,
  ClinicPermission.rolesView,
  ClinicPermission.complianceView,
  ClinicPermission.notificationsManage,
];

/// Every side-panel destination of the clinic web app.
const clinicNavRoutes = [
  '/clinic',
  '/clinic/patients',
  '/clinic/appointments',
  '/clinic/queue',
  '/clinic/laboratory',
  '/clinic/laboratory/orders',
  '/clinic/laboratory/tests',
  '/clinic/laboratory/external',
  '/clinic/billing/invoices',
  '/clinic/billing/payments',
  '/clinic/billing/refunds',
  '/clinic/expenses',
  '/clinic/finance',
  '/clinic/finance/reports',
  '/clinic/reports',
  '/clinic/notifications',
  '/clinic/doctors',
  '/clinic/staff',
  '/clinic/invitations',
  '/clinic/availability',
  '/clinic/appointment-types',
  '/clinic/billing/services',
  '/clinic/branches',
  '/clinic/settings',
  '/clinic/access',
  '/clinic/compliance',
  '/clinic/notifications/admin',
];

Map<String, Object?> _appt(
  String id,
  String date,
  String start,
  String end,
  String status, {
  String patient = 'Asha Patil',
  String? token,
}) => {
  'appointmentId': id,
  'reference': 'APT-20261208-AB12',
  'branchId': 'br_1',
  'doctorId': 'dr_1',
  'doctorName': 'Dr Rao',
  'patientId': 'pt_1',
  'patientName': patient,
  'patientMrn': 'MRN-000029',
  'typeId': 'aty_1',
  'typeName': 'General',
  'localDate': date,
  'startTime': start,
  'endTime': end,
  'timezone': 'Asia/Kolkata',
  'durationMinutes': 15,
  'source': 'reception',
  'status': status,
  'needsAttention': false,
  'tokenDisplay': token,
};

/// Sample data shared by the localization checks: words in these values are
/// user data and are allowed to stay in English on translated screens.
final class L10nFixture {
  L10nFixture({DateTime? now}) : today = RegionalDisplay.today(now: now);

  final String today;

  late final appointments = [
    _appt('apt_1', today, '09:00', '09:15', 'confirmed', token: 'A001'),
    _appt(
      'apt_2',
      today,
      '17:00',
      '17:15',
      'checked_in',
      patient: 'Ravi Kumar',
    ),
    _appt('apt_3', today, '17:15', '17:30', 'cancelled', patient: 'Meena Iyer'),
  ];

  final patients = [
    for (var i = 1; i <= 3; i++)
      {
        'patientId': 'pt_$i',
        'mrn': 'MRN-00002$i',
        'fullName': ['Asha Patil', 'Ravi Kumar', 'Meena Iyer'][i - 1],
        'dateOfBirth': '2019-05-14',
        'gender': i.isEven ? 'male' : 'female',
        'maskedPhone': 'XXXXXX000$i',
        'status': 'active',
        'branchId': 'br_1',
        'linked': false,
        'createdAt': '2026-06-01T10:00:00Z',
      },
  ];

  final notifications = [
    {
      'notificationId': 'n_1',
      'title': 'Appointment booked',
      'body': 'Asha Patil, 09:00',
      'createdAt': '2026-12-08T03:30:00Z',
      'read': false,
    },
  ];

  /// Words that come from the data above, the brand, acronyms or codes.
  Set<String> get dataWords => {
    for (final v in [
      'Asha Patil Ravi Kumar Meena Iyer Dr Rao General Main Green Valley',
      'Clinic Appointment booked EazyClinic Avail404 OPC Private Limited',
      'MRN APT AB XXXXXX DEV CSV PDF UPI GST GSTIN INR SMS ID UTC',
      // the signed-in test user, avatar initials, the plan name
      'Test User TU AP MI RK DR GV Starter',
      // product names and language codes shown as examples
      'Firebase WhatsApp Razorpay Excel en ta hi ar',
      // India's postal code name; CLDR Hindi writes am/pm in Latin
      'PIN am pm',
      // file formats and sizes
      'PNG JPEG WebP KB MB',
    ])
      ...v.split(' '),
  };

  FakeRepo repo() => FakeRepo()
    ..on('entitlements', (a, n) => entitlementsJson())
    ..on('getMap', (a, n) {
      final path = a[0]! as String;
      if (path.startsWith('/members/current/permissions')) {
        return {
          'tenantId': 'ten_1',
          'role': 'clinic_owner',
          'allBranches': true,
          'branches': [
            {'branchId': 'br_1', 'name': 'Main'},
          ],
          'accessLevel': 'full',
          'writesAllowed': true,
          'permissions': allClinicPermissions,
        };
      }
      if (path == '/clinics/current') {
        return {
          'tenantId': 'ten_1',
          'status': 'active',
          'profile': {'name': 'Green Valley Clinic'},
        };
      }
      if (path == '/notifications/unread-count') return {'unread': 1};
      if (path.startsWith('/appointments/apt_')) {
        return {...appointments.first, 'history': <Object?>[]};
      }
      if (path.startsWith('/patients/pt_')) return patients.first;
      if (path == '/appointments/available-slots') {
        return {
          'date': today,
          'day': {
            'closed': false,
            'sessions': [
              {'from': '09:00', 'to': '13:00'},
            ],
            'breaks': <Object?>[],
            'blocked': <Object?>[],
          },
          'slots': [
            {'startTime': '09:00'},
            {'startTime': '09:15'},
          ],
        };
      }
      return ownerAccess(path);
    })
    ..on('getList', (a, n) {
      final path = a[0]! as String;
      return switch (path) {
        '/branches' => [
          {
            'branchId': 'br_1',
            'name': 'Main',
            'status': 'active',
            'timezone': 'Asia/Kolkata',
          },
        ],
        '/doctors' => [
          {'doctorId': 'dr_1', 'fullName': 'Dr Rao', 'status': 'active'},
        ],
        '/appointment-types' => [
          {'typeId': 'aty_1', 'name': 'General', 'durationMinutes': 15},
        ],
        '/appointments' => appointments,
        '/patients' => patients,
        '/notifications' => notifications,
        _ => <Map<String, Object?>>[],
      };
    })
    ..on('list', (a, n) {
      final path = a[0]! as String;
      return switch (path) {
        '/appointments' => listOf(appointments),
        '/patients' => listOf(patients),
        '/notifications' => listOf(notifications),
        _ => listOf([]),
      };
    });

  Widget app() => buildApp(
    repo: repo(),
    session: sessionWith(
      memberships: [
        const MembershipSummaryDto(tenantId: 'ten_1', role: 'clinic_owner'),
      ],
    ),
  );
}

/// Excel's own menu path, quoted in the import help in every language.
const excelMenuPath = 'File → Save As → "CSV UTF-8"';

/// Every visible text on screen (Text, RichText, field labels and hints).
List<String> visibleTexts(Element root) {
  final out = <String>[];
  void visit(Element e) {
    final w = e.widget;
    if (w is RichText) out.add(w.text.toPlainText());
    e.visitChildElements(visit);
  }

  visit(root);
  return out;
}
