import 'dart:convert';

/// Android notification channel shared by the patient and doctor apps. The
/// backend names it in every FCM message (`fcmAndroidChannelId` in
/// `backend/lib/features/notifications/notification_core.dart`); keep the two
/// in step.
const String pushChannelId = 'eazyclinic_updates';

/// One push message as the apps see it (ADR 118).
///
/// The text is generic by design (it shows on lock screens). [data] carries
/// only ids: what kind of event it was and which record it is about. The app
/// loads the record itself, through the API, with the user's own access.
class PushMessage {
  const PushMessage({this.title, this.body, this.data = const {}});

  final String? title;
  final String? body;
  final Map<String, String> data;

  /// Event type, for example `appointment_booked`.
  String? get type => data['type'];

  /// The clinic (tenant) the message is about.
  String? get clinicId => data['clinicId'];

  /// What a tap opens: `appointment`, `lab_report`, `invoice`, ...
  String? get resourceType => data['resourceType'];
  String? get resourceId => data['resourceId'];

  /// Stable id of this delivery; also used as the notification id so the
  /// same message never shows twice.
  String? get deliveryId => data['deliveryId'];

  /// Notification id for the Android notification bar.
  int get notificationId =>
      (deliveryId ?? '$type:$resourceId:$title').hashCode & 0x7fffffff;

  /// For a local notification's payload (the tap hands it back).
  String encode() => jsonEncode({'title': title, 'body': body, 'data': data});

  /// The reverse of [encode]; `null` for anything that is not a message.
  static PushMessage? decode(String? payload) {
    if (payload == null || payload.isEmpty) return null;
    try {
      final j = jsonDecode(payload);
      if (j is! Map) return null;
      final d = j['data'];
      return PushMessage(
        title: j['title'] is String ? j['title'] as String : null,
        body: j['body'] is String ? j['body'] as String : null,
        data: d is Map
            ? {
                for (final e in d.entries)
                  if (e.key is String && e.value is String)
                    e.key as String: e.value as String,
              }
            : const {},
      );
    } on FormatException {
      return null;
    }
  }
}
