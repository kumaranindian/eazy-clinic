import 'package:flutter/widgets.dart';

/// Texts used inside design-system widgets (labels, tooltips, semantics).
///
/// The package has no dependency on any app localization. An app installs an
/// [EcTextsScope] built from its own localizations; without one the English
/// defaults below are used, so widgets never show keys or blanks.
class EcTexts {
  const EcTexts({
    this.retry = 'Try again',
    this.loading = 'Loading',
    this.password = 'Password',
    this.showPassword = 'Show password',
    this.hidePassword = 'Hide password',
    this.search = 'Search',
    this.clearSearch = 'Clear search',
    this.back = 'Back',
    this.errorTitle = 'Something went wrong',
    this.errorMessage = 'Please check your connection and try again.',
    this.confirm = 'Confirm',
    this.cancel = 'Cancel',
    this.loadingEllipsis = 'Loading…',
    this.openNavigation = 'Open navigation menu',
    this.expandNavigation = 'Expand navigation',
    this.collapseNavigation = 'Collapse navigation',
    this.mainNavigation = 'Main navigation',
    this.brandLabel = 'EazyClinic. You Care. We Manage.',
    this.dateRange = 'Date range',
    this.anyTime = 'Any time',
    this.today = 'Today',
    this.yesterday = 'Yesterday',
    this.last7Days = 'Last 7 days',
    this.last30Days = 'Last 30 days',
    this.thisMonth = 'This month',
    this.lastMonth = 'Last month',
    this.last12Months = 'Last 12 months',
    this.customRange = 'Custom range…',
    this.clearDates = 'Clear dates',
    this.firstPage = 'First page',
    this.previousPage = 'Previous page',
    this.nextPage = 'Next page',
    this.records = 'records',
    this.pageLabel = _pageLabel,
    this.showingRange = _showingRange,
    this.formatDay,
    this.languageTag = 'en',
  });

  final String retry;
  final String loading;
  final String password;
  final String showPassword;
  final String hidePassword;
  final String search;
  final String clearSearch;
  final String back;
  final String errorTitle;
  final String errorMessage;
  final String confirm;
  final String cancel;

  /// Helper text of a dropdown whose choices are loading.
  final String loadingEllipsis;
  final String openNavigation;
  final String expandNavigation;
  final String collapseNavigation;
  final String mainNavigation;

  /// Semantics label of the brand logo.
  final String brandLabel;

  // Date-range filter.
  final String dateRange;
  final String anyTime;
  final String today;
  final String yesterday;
  final String last7Days;
  final String last30Days;
  final String thisMonth;
  final String lastMonth;
  final String last12Months;
  final String customRange;
  final String clearDates;

  // Pagination.
  final String firstPage;
  final String previousPage;
  final String nextPage;

  /// Default plural noun of a paged list.
  final String records;

  /// "Page 2" / "Page 2 of 7".
  final String Function(int page, int? pages) pageLabel;

  /// "Showing 21–40 of 135 patients" ([total] may be unknown).
  final String Function(int from, int to, int? total, String noun) showingRange;

  /// A calendar day with its year ("8 Dec 2026"); null uses the Material
  /// localizations.
  final String Function(DateTime day)? formatDay;

  /// Language of these texts; a change rebuilds the dependents.
  final String languageTag;

  static String _pageLabel(int page, int? pages) =>
      pages == null ? 'Page $page' : 'Page $page of $pages';

  static String _showingRange(int from, int to, int? total, String noun) =>
      total == null
      ? 'Showing $from–$to $noun'
      : 'Showing $from–$to of $total $noun';

  static const EcTexts english = EcTexts();

  /// Texts of the nearest [EcTextsScope], or the English defaults.
  static EcTexts of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<EcTextsScope>()?.texts ??
      english;
}

/// Provides [EcTexts] to the widgets below it. Changing [texts] rebuilds the
/// dependents, so switching language updates design-system widgets in place.
class EcTextsScope extends InheritedWidget {
  const EcTextsScope({required this.texts, required super.child, super.key});

  final EcTexts texts;

  @override
  bool updateShouldNotify(EcTextsScope oldWidget) =>
      oldWidget.texts.languageTag != texts.languageTag ||
      oldWidget.texts.retry != texts.retry ||
      oldWidget.texts.password != texts.password ||
      oldWidget.texts.back != texts.back ||
      oldWidget.texts.errorTitle != texts.errorTitle ||
      oldWidget.texts.search != texts.search;
}

/// Wraps a widget so it always lays out left-to-right (identifiers, phone
/// numbers, invoice and patient numbers inside right-to-left screens).
class EcLtrText extends StatelessWidget {
  const EcLtrText(this.text, {this.style, super.key});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.ltr,
    child: Text(text, style: style, textAlign: TextAlign.start),
  );
}
