import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../../core/data/document_store.dart';
import '../clinic/common/clinic_deps.dart';
import '../notifications/notification_core.dart';
import '../notifications/notification_hub.dart';

/// Categories of patient notifications (see PATIENT_NOTIFICATION_WORKFLOW.md).
const List<String> notificationCategories = [
  'appointment_booked',
  'appointment_confirmed',
  'appointment_rescheduled',
  'appointment_cancelled',
  'appointment_reminder',
  'token_generated',
  'doctor_calling',
  'queue_changed',
  'summary_available',
  'prescription_available',
  'report_available',
  'followup_reminder',
  'invoice_generated',
  'payment_received',
  'refund_status',
  'clinic_announcement',
];

/// Writes in-app notifications for a patient account.
///
/// This is the single interface through which anything tells a patient about
/// something. It stores the in-app inbox entry only; delivering a push message
/// (FCM) and scheduling reminders belong to the Phase 10 notification module,
/// which will call this same interface so there is one notification system.
///
/// Text must never carry diagnoses, medicines or amounts: it is shown on lock
/// screens. Detail is fetched from the authorized API after the tap.
class PortalNotifier {
  PortalNotifier(this._d);

  final ClinicDeps _d;

  /// Set by the clinic module. When present, notifications that belong to a
  /// clinic go through the durable event pipeline (outbox, preferences,
  /// templates, channels, delivery tracking); otherwise the in-app entry is
  /// written directly, as before.
  NotificationHub? hub;

  /// Idempotent: the same [dedupeKey] never creates a second entry.
  Future<void> publish({
    required String accountId,
    required String category,
    required String title,
    required String body,
    required String dedupeKey,
    String? clinicId,
    String? resourceType,
    String? resourceId,
  }) async {
    final h = hub;
    if (h != null && clinicId != null) {
      final eventId = await h.emit(
        tenantId: clinicId,
        type: category,
        dedupeKey: dedupeKey,
        accountId: accountId,
        resourceType: resourceType,
        resourceId: resourceId,
        fallbackTitle: title,
        fallbackBody: body,
      );
      await h.processNow(clinicId, eventId);
      return;
    }
    final id =
        'n_${sha256.convert(utf8.encode('$accountId:$dedupeKey')).toString().substring(0, 24)}';
    try {
      await _d.store.commit([
        CreateOp(
          'patient_notifications/$id',
          {
            'notificationId': id,
            'accountId': accountId,
            'category': category,
            'title': title,
            'body': body,
            'clinicId': clinicId,
            'resourceType': resourceType,
            'resourceId': resourceId,
            'read': false,
            'createdAt': _d.now,
          }..removeWhere((k, v) => v == null),
        ),
      ]);
    } on AlreadyExistsException {
      // already delivered
    }
  }

  /// Notifies the patient account linked to a clinic patient record, if any.
  /// Clinics call this for events about a patient who has not linked an
  /// account: it simply does nothing.
  Future<void> publishForPatient(
    String tenantId,
    String patientId, {
    required String category,
    required String title,
    required String body,
    required String dedupeKey,
    String? resourceType,
    String? resourceId,
  }) async {
    final p = await _d.store.get('tenants/$tenantId/patients/$patientId');
    final account = p?['patientAccountId'] as String?;
    if (account == null) return;
    await publish(
      accountId: account,
      category: category,
      title: title,
      body: body,
      dedupeKey: dedupeKey,
      clinicId: tenantId,
      resourceType: resourceType,
      resourceId: resourceId,
    );
  }

  /// Tells the clinic's doctor (a staff user) about an event. Requires the
  /// event pipeline; without it nothing is sent.
  Future<void> notifyDoctor(
    String tenantId,
    String? doctorId, {
    required String category,
    required String title,
    required String body,
    required String dedupeKey,
    String? resourceType,
    String? resourceId,
  }) async {
    final h = hub;
    if (h == null || doctorId == null) return;
    final eventId = await h.emit(
      tenantId: tenantId,
      type: category,
      dedupeKey: 'staff:$dedupeKey',
      staffDoctorId: doctorId,
      resourceType: resourceType,
      resourceId: resourceId,
      fallbackTitle: title,
      fallbackBody: body,
    );
    await h.processNow(tenantId, eventId);
  }

  /// Tells an appointment's doctor that a patient booked, moved, cancelled
  /// or checked in to it from the patient app (ADR 118).
  Future<void> notifyDoctorOfAppointment(
    String tenantId,
    Map<String, Object?> appointment,
    String type,
  ) async {
    final text = doctorAppointmentText[type];
    final doctorId = appointment['doctorId'];
    final id = appointment['appointmentId'];
    if (text == null || doctorId is! String || id is! String) return;
    try {
      await notifyDoctor(
        tenantId,
        doctorId,
        category: type,
        title: text.$1,
        body: text.$2,
        dedupeKey: 'doctor:$type:$id:${appointment['startUtc'] ?? ''}:',
        resourceType: 'appointment',
        resourceId: id,
      );
    } on Object {
      // best effort: the durable event is retried by the worker
    }
  }
}
