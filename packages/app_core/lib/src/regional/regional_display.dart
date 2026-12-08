import 'package:country_config/country_config.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

/// Display settings used by every screen's date, time, number and money
/// text. The app root ([LocalizedAppScope]) keeps it in step with the user's
/// language and the clinic's configuration; screens call the static helpers.
///
/// * Instants are stored in UTC. They are shown in the **branch or clinic
///   time zone** when known (never silently the device zone for clinic
///   events); platform-level screens with no clinic fall back to the device
///   zone.
/// * Money is minor units plus an ISO 4217 code; the number of decimals comes
///   from the currency. Amounts are never converted.
/// * Defaults before a clinic configuration is known: English, Indian number
///   grouping, rupee (the behaviour of clinics created before country
///   configuration).
abstract final class RegionalDisplay {
  static String _language = 'en';
  static String? _countryCode;
  static String? _timezone;
  static String _currency = 'INR';

  /// Loads date symbols for all locales. Call once before `runApp`.
  static Future<void> ensureInitialized() async {
    await initializeDateFormatting();
    _latinDigits();
  }

  /// Digit policy (see [_safe]): Arabic dates use Western digits even after
  /// `flutter_localizations` registers its own Arabic date symbols, whose
  /// zero digit is Arabic-Indic.
  static void _latinDigits() {
    for (final l in const ['ar', 'ar_EG', 'ar_SA', 'ar_DZ']) {
      DateFormat.useNativeDigitsByDefaultFor(l, false);
    }
  }

  /// Sets the active display settings.
  static void update({
    required String language,
    String? countryCode,
    String? timezone,
    String? currency,
  }) {
    _language = language;
    _countryCode = countryCode;
    _timezone = timezone;
    _currency = currency ?? 'INR';
    Intl.defaultLocale = locale;
    _latinDigits();
  }

  /// Back to the pre-configuration defaults.
  static void reset() => update(language: 'en');

  /// ICU locale for formatting, e.g. `en-IN`, `ar-AE`, `hi-IN`.
  static String get locale {
    final country = _countryCode ?? 'IN';
    return '$_language-$country';
  }

  static String get currency => _currency;
  static String? get timezone => _timezone;

  /// The clinic's country (ISO alpha-2); India before configuration.
  static String get countryCode => _countryCode ?? 'IN';

  /// English name of [countryCode] (`India`, `United Arab Emirates`).
  static String get countryName {
    for (final c in BaselineCountries.all()) {
      if (c.code == countryCode) return c.name;
    }
    return countryCode;
  }

  /// Runs [format] with the best locale for which data is available (full
  /// locale, then language, then English).
  ///
  /// Digit policy: Arabic always uses Western (Latin) digits, whatever the
  /// clinic's country, so dates, amounts, MRNs, tokens and phone numbers on
  /// one screen never mix two digit systems (`ar_EG` data would otherwise
  /// switch to Arabic-Indic digits).
  static String _safe(String Function(String locale) format) {
    final candidates = _language == 'ar'
        ? const ['ar', 'en']
        : [locale, _language, 'en'];
    for (final l in candidates) {
      try {
        return format(l);
      } on Object {
        // locale data not loaded: try the next, more general, locale
      }
    }
    return '—';
  }

  static DateTime? _parse(Object? iso) =>
      iso is String ? DateTime.tryParse(iso)?.toUtc() : null;

  static bool _hasZone(String? tz) => tz != null && Timezones.isValid(tz);

  /// Today's calendar date (`YYYY-MM-DD`) in [timezone] (a branch zone),
  /// else the clinic zone, else the device: at 22:13 in India a browser in
  /// another zone (or a UTC test clock) must still say the clinic's date.
  static String today({String? timezone, DateTime? now}) =>
      isoDayIn(now ?? DateTime.now(), timezone: timezone);

  /// The calendar date of [instant] in [timezone] (see [today]).
  static String isoDayIn(DateTime instant, {String? timezone}) {
    final tz = timezone ?? _timezone;
    final d = _hasZone(tz) ? Timezones.toZone(instant, tz!) : instant.toLocal();
    String two(int v) => v.toString().padLeft(2, '0');
    return '${d.year.toString().padLeft(4, '0')}-${two(d.month)}-${two(d.day)}';
  }

  /// `2026-06-01T18:30:00Z` → `2 Jun 2026` in the clinic/branch zone.
  static String date(Object? iso, {String? timezone}) {
    final d = _parse(iso);
    if (d == null) return '—';
    final tz = timezone ?? _timezone;
    return _safe(
      (l) => _hasZone(tz)
          ? LocaleFormatter(l).date(d, tz!)
          : DateFormat.yMMMd(l.replaceAll('-', '_')).format(d.toLocal()),
    );
  }

  static String time(Object? iso, {String? timezone}) {
    final d = _parse(iso);
    if (d == null) return '—';
    final tz = timezone ?? _timezone;
    return _safe(
      (l) => _hasZone(tz)
          ? LocaleFormatter(l).time(d, tz!)
          : DateFormat.jm(l.replaceAll('-', '_')).format(d.toLocal()),
    );
  }

  static String dateTime(Object? iso, {String? timezone}) {
    final d = _parse(iso);
    if (d == null) return '—';
    final tz = timezone ?? _timezone;
    return _safe(
      (l) => _hasZone(tz)
          ? LocaleFormatter(l).dateTime(d, tz!)
          : DateFormat.yMMMd(
              l.replaceAll('-', '_'),
            ).add_jm().format(d.toLocal()),
    );
  }

  /// A calendar date (`2027-01-26`, no time or zone) →
  /// `Tue, 26 Jan 2027` in the active locale. Never shifted by a time zone.
  static String calendarDate(Object? isoDate) {
    final d = isoDate is String ? DateTime.tryParse(isoDate) : null;
    if (d == null) return '—';
    final day = DateTime(d.year, d.month, d.day);
    // English keeps its established `Tue, 26 Jan 2027`; other languages use
    // their own order and punctuation (Arabic comma, Tamil word order).
    return _safe(
      (l) =>
          (l.startsWith('en')
                  ? DateFormat('EEE, d MMM y', _icu(l))
                  : DateFormat.yMMMEd(_icu(l)))
              .format(day),
    );
  }

  /// A calendar date (`2026-12-08`) → `8 Dec 2026` in the active language
  /// (Latin digits in Arabic). Never shifted by a time zone.
  static String shortDate(Object? isoDate) {
    final day = _calendarDay(isoDate);
    if (day == null) return '—';
    return _safe((l) => DateFormat.yMMMd(_icu(l)).format(day));
  }

  /// `2026-12-08` → `8 Dec` (no year), for week headers and chips.
  static String dayMonth(Object? isoDate) {
    final day = _calendarDay(isoDate);
    if (day == null) return '—';
    return _safe((l) => DateFormat.MMMd(_icu(l)).format(day));
  }

  /// `2026-12-08` → `Tue`.
  static String weekdayShort(Object? isoDate) {
    final day = _calendarDay(isoDate);
    if (day == null) return '—';
    return _safe((l) => DateFormat.E(_icu(l)).format(day));
  }

  /// `2026-12-08` → `December 2026`.
  static String monthYear(Object? isoDate) {
    final day = _calendarDay(isoDate);
    if (day == null) return '—';
    return _safe((l) => DateFormat.yMMMM(_icu(l)).format(day));
  }

  /// A wall-clock time from the API (`17:00`, `09:30:00`) → the language's
  /// 24-hour form. The stored value is never changed.
  static String clock(Object? hhmm) {
    final m = hhmm is String
        ? RegExp(r'^(\d{1,2}):(\d{2})').firstMatch(hhmm)
        : null;
    if (m == null) return hhmm is String && hhmm.isNotEmpty ? hhmm : '—';
    final t = DateTime(2000, 1, 1, int.parse(m[1]!), int.parse(m[2]!));
    return _safe((l) => DateFormat.Hm(_icu(l)).format(t));
  }

  /// `17:00`, `17:15` → `17:00–17:15`.
  static String clockRange(Object? start, Object? end) =>
      end == null || end == '' ? clock(start) : '${clock(start)}–${clock(end)}';

  static DateTime? _calendarDay(Object? isoDate) {
    final d = isoDate is DateTime
        ? isoDate
        : isoDate is String
        ? DateTime.tryParse(isoDate)
        : null;
    return d == null ? null : DateTime(d.year, d.month, d.day);
  }

  static String _icu(String l) => l.replaceAll('-', '_');

  static String number(num value, {int? decimalDigits}) => _safe(
    (l) => LocaleFormatter(l).number(value, decimalDigits: decimalDigits),
  );

  /// Minor units of [currency] (defaults to the clinic currency). `—` when
  /// [minor] is not a whole number.
  static String money(Object? minor, [Object? currency]) {
    if (minor is! int) return '—';
    final code = currency is String && Currency.isWellFormed(currency)
        ? currency
        : _currency;
    return _safe((l) => LocaleFormatter(l).currency(minor, code));
  }

  /// Short label for money input fields: the symbol when the currency has an
  /// unambiguous one, else its ISO code.
  static String currencyLabel([Object? currency]) {
    final code = currency is String && Currency.isWellFormed(currency)
        ? currency
        : _currency;
    return LocaleFormatter.currencySymbols[code] ?? code;
  }
}
