import 'dart:typed_data';

import 'package:app_core/app_core.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../control_plane/providers.dart' show noRetry;

final patientDetailProvider = FutureProvider.autoDispose.family<Json, String>(
  retry: noRetry,
  (ref, id) =>
      ref.watch(controlPlaneRepositoryProvider).getMap('/patients/$id'),
);

final emergencyContactsProvider = FutureProvider.autoDispose
    .family<Json, String>(
      retry: noRetry,
      (ref, id) => ref
          .watch(controlPlaneRepositoryProvider)
          .getMap('/patients/$id/emergency-contacts'),
    );

/// Consent purposes with the exact text and version the patient must be shown.
final consentCatalogProvider = FutureProvider.autoDispose<Json>(
  retry: noRetry,
  (ref) => ref.watch(controlPlaneRepositoryProvider).getMap('/consent-catalog'),
);

class PickedDocument {
  const PickedDocument(this.name, this.bytes, this.contentType);
  final String name;
  final Uint8List bytes;
  final String contentType;
}

/// Document file picker, replaceable in tests.
final documentPickerProvider = Provider<Future<PickedDocument?> Function()>(
  (ref) => () async {
    final file = await openFile(
      acceptedTypeGroups: const [
        XTypeGroup(
          label: 'Documents',
          extensions: ['pdf', 'png', 'jpg', 'jpeg', 'webp'],
          mimeTypes: [
            'application/pdf',
            'image/png',
            'image/jpeg',
            'image/webp',
          ],
        ),
      ],
    );
    if (file == null) return null;
    final name = file.name.toLowerCase();
    final type = name.endsWith('.pdf')
        ? 'application/pdf'
        : name.endsWith('.png')
        ? 'image/png'
        : name.endsWith('.webp')
        ? 'image/webp'
        : 'image/jpeg';
    return PickedDocument(file.name, await file.readAsBytes(), type);
  },
);

/// Date of birth for display, in the user's language. An estimated one (only
/// the age was known at registration) is shown as an age so it is never
/// mistaken for a real date.
String birthLabel(AppLocalizations t, Map<String, Object?> p) {
  final dob = '${p['dateOfBirth'] ?? ''}';
  if (p['dateOfBirthEstimated'] != true) {
    return dob.isEmpty ? '—' : RegionalDisplay.shortDate(dob);
  }
  final d = DateTime.tryParse(dob);
  if (d == null) return t.patientAgeEstimated;
  final now = DateTime.now();
  var age = now.year - d.year;
  if (now.month < d.month || (now.month == d.month && now.day < d.day)) age--;
  return t.patientAboutYearsEstimated(age);
}
