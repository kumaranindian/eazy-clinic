import 'package:flutter/widgets.dart';

/// Keeps Latin-script tokens (brand names, MRNs such as `MRN-000029`, queue
/// tokens such as `A001`, email addresses, phone numbers, invoice numbers) in
/// left-to-right order inside right-to-left text, so Arabic screens never
/// show `000029-MRN` or move a `+` to the wrong end of a phone number.
///
/// Uses the Unicode isolate marks LRI (U+2066) and PDI (U+2069), which
/// affect only the wrapped run. In left-to-right languages the text is
/// returned unchanged. For a standalone code use the design system's
/// `EcLtrText`; this helper is for tokens inside a translated sentence.
extension BidiTextContext on BuildContext {
  String ltr(Object? text) {
    final s = '${text ?? ''}';
    if (s.isEmpty) return s;
    return Directionality.maybeOf(this) == TextDirection.rtl
        ? ltrIsolate(s)
        : s;
  }
}

/// [s] wrapped in a left-to-right isolate (U+2066 … U+2069).
String ltrIsolate(String s) =>
    '${String.fromCharCode(0x2066)}$s${String.fromCharCode(0x2069)}';
