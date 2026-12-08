import 'dart:async';

import 'package:app_core/app_core.dart'
    show
        ApiFailure,
        ApiResult,
        AppL10nContext,
        AppLocalizations,
        RegionalDisplay;
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../control_plane/data/control_plane_repository.dart';
import 'async_body.dart';
import 'paged_list.dart';
import 'ui_kit.dart';

/// A filter control of a [TableListScreen]; each one owns one query param.
sealed class TableFilter {
  const TableFilter(this.label, this.param, {this.width = 200, this.yieldsTo});

  final String label;
  final String param;
  final double width;

  /// Another filter's param; while that one has a value this one is
  /// disabled and not sent (for filters the API refuses to combine).
  final String? yieldsTo;
}

/// A fixed set of choices; `null` (the first entry) means "all".
class ChoiceFilter extends TableFilter {
  const ChoiceFilter(
    super.label,
    super.param, {
    required this.options,
    this.allLabel,
    super.width,
    super.yieldsTo,
  });

  /// (wire value, label).
  final List<(String, String)> options;

  /// The "all" choice; defaults to "All" in the user's language.
  final String? allLabel;
}

/// Free text sent after typing pauses (exact ids, action codes).
class TextFilter extends TableFilter {
  const TextFilter(
    super.label,
    super.param, {
    this.hint,
    this.search = false,
    super.width,
    super.yieldsTo,
  });

  final String? hint;

  /// Shown first, as the list's search box (magnifier, no label).
  final bool search;
}

/// The date-range filter: which field it applies to, if the API offers a
/// choice (`dateField`), and its label.
class DateFilter {
  const DateFilter({this.label, this.fields = const []});

  /// Defaults to "Date range" in the user's language.
  final String? label;

  /// (wire value of `dateField`, label); the first is the default. Empty
  /// when the list has a single date field.
  final List<(String, String)> fields;
}

/// Admin list screen with a header, an optional summary strip, a filter bar
/// (date range, choices, text), a column table and either numbered pages
/// ([pageSize], with "21–40 of 135" when the API counts) or "Load more".
///
/// Every filter becomes a query parameter, so filtering happens on the
/// server and the result is exact across pages. Dates are local calendar
/// days, sent as UTC instants: `from` is the first day's midnight, `to` the
/// midnight after the last day (exclusive).
class TableListScreen extends ConsumerStatefulWidget {
  const TableListScreen({
    required this.title,
    required this.path,
    required this.columns,
    required this.emptyTitle,
    required this.emptyMessage,
    this.subtitle,
    this.summary,
    this.filters = const [],
    this.dateFilter,
    this.actions = const [],
    this.onRowTap,
    this.rowSemanticLabel,
    this.minTableWidth = 960,
    this.noun,
    this.nounOne,
    this.now,
    this.fixedParams = const {},
    this.pageSize,
    this.withTotal = true,
    super.key,
  });

  final String title;
  final String? subtitle;
  final String path;
  final List<EcTableColumn<Json>> columns;
  final String emptyTitle;
  final String emptyMessage;

  /// Shown between the header and the filters (stat tiles).
  final Widget? summary;
  final List<TableFilter> filters;
  final DateFilter? dateFilter;
  final List<Widget> actions;
  final ValueChanged<Json>? onRowTap;
  final String Function(Json row)? rowSemanticLabel;
  final double minTableWidth;

  /// Plural noun for the result line ("plans", "entries"), already in the
  /// user's language; defaults to "records".
  final String? noun;

  /// Singular of [noun] ("plan", "entry"); defaults to "record".
  final String? nounOne;

  /// Today, for date presets (tests).
  final DateTime? now;

  /// Query parameters set by the screen rather than the filter bar (the
  /// branch chosen in the header).
  final Map<String, String> fixedParams;

  /// Rows per page for numbered pages; null keeps "Load more".
  final int? pageSize;

  /// In page mode, ask the API for the total count (`withTotal=true`).
  final bool withTotal;

  @override
  ConsumerState<TableListScreen> createState() => _TableListScreenState();
}

class _TableListScreenState extends ConsumerState<TableListScreen> {
  final Map<String, String> _values = {};
  final Map<String, TextEditingController> _text = {};
  Timer? _debounce;
  DateTimeRange? _range;
  String? _dateField;

  // Numbered pages: the cursor of each page reached so far (page 1 has
  // none), the current page, and the last page shown while the next loads.
  List<String?> _cursors = [null];
  int _page = 1;
  ListQuery? _pagedQuery;
  ApiResult? _lastPage;

  @override
  void initState() {
    super.initState();
    for (final f in widget.filters.whereType<TextFilter>()) {
      _text[f.param] = TextEditingController();
    }
    final fields = widget.dateFilter?.fields ?? const [];
    _dateField = fields.isEmpty ? null : fields.first.$1;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    for (final c in _text.values) {
      c.dispose();
    }
    super.dispose();
  }

  String get _noun => widget.noun ?? context.l10n.listNounRecords;
  String get _nounOne => widget.nounOne ?? context.l10n.listNounRecord;

  bool _yielding(TableFilter f) =>
      f.yieldsTo != null && (_values[f.yieldsTo] ?? '').isNotEmpty;

  bool get _filtered =>
      _range != null ||
      widget.filters.any((f) => (_values[f.param] ?? '').isNotEmpty);

  void _clear() {
    _debounce?.cancel();
    for (final c in _text.values) {
      c.clear();
    }
    setState(() {
      _values.clear();
      _range = null;
    });
  }

  ListQuery _query() {
    final params = <String, String>{
      ...widget.fixedParams,
      for (final f in widget.filters)
        if (!_yielding(f)) f.param: _values[f.param] ?? '',
    };
    final r = _range;
    if (r != null) {
      params['from'] = r.start.toUtc().toIso8601String();
      final dayAfter = DateTime(r.end.year, r.end.month, r.end.day + 1);
      params['to'] = dayAfter.toUtc().toIso8601String();
      // The field only matters when there is a range to apply it to.
      if (_dateField != null) params['dateField'] = _dateField!;
    } else if (_dateField != null &&
        _dateField != widget.dateFilter!.fields.first.$1) {
      // A non-default field also changes the sort order (e.g. ending soonest).
      params['dateField'] = _dateField!;
    }
    return ListQuery(widget.path, params);
  }

  Widget _filter(TableFilter f) {
    final off = _yielding(f);
    if (f is TextFilter && f.search) {
      return SizedBox(
        width: f.width,
        child: EcSearchField(
          key: ValueKey('filter-${f.param}'),
          hint: f.hint ?? f.label,
          controller: _text[f.param],
          onChanged: (v) {
            _debounce?.cancel();
            _debounce = Timer(const Duration(milliseconds: 400), () {
              if (mounted) setState(() => _values[f.param] = v.trim());
            });
          },
        ),
      );
    }
    final Widget field = switch (f) {
      ChoiceFilter() => EcDropdown<String?>(
        key: ValueKey('filter-${f.param}'),
        label: f.label,
        items: [null, for (final o in f.options) o.$1],
        value: off ? null : _values[f.param],
        itemLabel: (v) => v == null
            ? f.allLabel ?? context.l10n.commonAll
            : f.options.firstWhere((o) => o.$1 == v).$2,
        disabledText: off ? context.l10n.listNotCombined : null,
        onChanged: (v) => setState(() => _values[f.param] = v ?? ''),
      ),
      TextFilter() => EcTextField(
        key: ValueKey('filter-${f.param}'),
        label: f.label,
        hint: f.hint,
        controller: _text[f.param],
        enabled: !off,
        onChanged: (v) {
          _debounce?.cancel();
          _debounce = Timer(const Duration(milliseconds: 400), () {
            if (mounted) setState(() => _values[f.param] = v.trim());
          });
        },
      ),
    };
    return SizedBox(width: f.width, child: field);
  }

  Widget _filterBar() {
    final date = widget.dateFilter;
    bool isSearch(TableFilter f) => f is TextFilter && f.search;
    return EcCard(
      child: Wrap(
        spacing: EcSpacing.md,
        runSpacing: EcSpacing.md,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (final f in widget.filters.where(isSearch)) _filter(f),
          if (date != null && date.fields.isNotEmpty)
            SizedBox(
              width: 150,
              child: EcDropdown<String>(
                key: const ValueKey('filter-dateField'),
                label: context.l10n.listDateOf,
                items: [for (final f in date.fields) f.$1],
                value: _dateField,
                itemLabel: (v) => date.fields.firstWhere((f) => f.$1 == v).$2,
                onChanged: (v) => setState(() => _dateField = v ?? _dateField),
              ),
            ),
          if (date != null)
            SizedBox(
              width: 240,
              child: EcDateRangeFilter(
                key: const ValueKey('filter-dates'),
                label: date.label ?? context.l10n.dateRangeLabel,
                value: _range,
                now: widget.now,
                onChanged: (r) => setState(() => _range = r),
              ),
            ),
          for (final f in widget.filters.where((f) => !isSearch(f))) _filter(f),
          if (_filtered)
            TextButton.icon(
              onPressed: _clear,
              icon: const Icon(Icons.filter_alt_off_outlined),
              label: Text(context.l10n.actionClearFilters),
            ),
        ],
      ),
    );
  }

  Widget _empty() => _filtered
      ? EcEmptyState(
          icon: Icons.filter_alt_off_outlined,
          title: context.l10n.listNoMatching(_noun),
          message: context.l10n.listNoMatchingMessage,
          actionLabel: context.l10n.actionClearFilters,
          onAction: _clear,
        )
      : EcEmptyState(title: widget.emptyTitle, message: widget.emptyMessage);

  Widget _failed(ApiFailure error, VoidCallback retry) => EcErrorState(
    title: error.code?.httpStatus == 403
        ? context.l10n.commonNotPermitted
        : context.l10n.listCouldNotLoad,
    message: error.displayMessage,
    onRetry: error.code?.httpStatus == 403 ? null : retry,
  );

  /// Numbered pages: page N is fetched with the cursor page N-1 returned;
  /// a change of filters starts again at page 1.
  Widget _paged(ListQuery query) {
    if (_pagedQuery != query) {
      _pagedQuery = query;
      _cursors = [null];
      _page = 1;
      _lastPage = null;
    }
    final size = widget.pageSize!;
    final request = (
      query: query,
      cursor: _cursors[_page - 1],
      size: size,
      withTotal: widget.withTotal,
    );
    final value = ref.watch(tablePageProvider(request));
    void reload() => ref.invalidate(tablePageProvider(request));
    final result = value.asData?.value ?? _lastPage;
    if (value.hasValue) _lastPage = value.value;
    final busy = value.isLoading;
    final rows = result?.list ?? const <Json>[];
    final meta = result?.page;

    final Widget body;
    if (result == null && busy) {
      body = const Padding(
        padding: EdgeInsets.all(EcSpacing.xxl),
        child: EcLoadingIndicator(),
      );
    } else if (value.hasError && !busy) {
      final e = value.error;
      body = e is ApiFailure
          ? _failed(e, reload)
          : _failed(
              ApiFailure(message: context.l10n.commonPleaseTryAgain),
              reload,
            );
    } else if (rows.isEmpty && _page == 1) {
      body = _empty();
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Keeps the current rows on screen while the next page loads.
          SizedBox(
            height: 2,
            child: busy ? const LinearProgressIndicator() : null,
          ),
          EcDataTable<Json>(
            key: const Key('table-list'),
            columns: widget.columns,
            rows: rows,
            onRowTap: widget.onRowTap,
            rowSemanticLabel: widget.rowSemanticLabel,
            minWidth: widget.minTableWidth,
          ),
          EcPagination(
            page: _page,
            pageSize: size,
            shown: rows.length,
            total: meta?.total,
            hasNext: meta?.hasMore ?? false,
            noun: _noun,
            busy: busy,
            onPage: (p) => setState(() {
              if (p > _page && _cursors.length <= _page) {
                _cursors.add(meta?.nextCursor);
              }
              _page = p;
            }),
          ),
        ],
      );
    }
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: widget.title,
          subtitle: widget.subtitle,
          actions: widget.actions,
        ),
        if (widget.summary != null) ...[
          widget.summary!,
          const SizedBox(height: EcSpacing.lg),
        ],
        _filterBar(),
        const SizedBox(height: EcSpacing.lg),
        body,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final query = _query();
    if (widget.pageSize != null) return _paged(query);
    final state = ref.watch(pagedListProvider(query));
    final notifier = ref.read(pagedListProvider(query).notifier);
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: widget.title,
          subtitle: widget.subtitle,
          actions: widget.actions,
        ),
        if (widget.summary != null) ...[
          widget.summary!,
          const SizedBox(height: EcSpacing.lg),
        ],
        _filterBar(),
        const SizedBox(height: EcSpacing.lg),
        if (state.loading)
          const Padding(
            padding: EdgeInsets.all(EcSpacing.xxl),
            child: EcLoadingIndicator(),
          )
        else if (state.error != null && state.items.isEmpty)
          EcErrorState(
            title: state.error!.code?.httpStatus == 403
                ? context.l10n.commonNotPermitted
                : context.l10n.listCouldNotLoad,
            message: state.error!.displayMessage,
            onRetry: state.error!.code?.httpStatus == 403
                ? null
                : notifier.refresh,
          )
        else if (state.items.isEmpty)
          _empty()
        else ...[
          Padding(
            padding: const EdgeInsets.only(bottom: EcSpacing.sm),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    state.hasMore
                        ? context.l10n.listShowingFirst(
                            state.items.length,
                            _noun,
                          )
                        : context.l10n.listCount(
                            state.items.length,
                            _noun,
                            _nounOne,
                          ),
                    style: EcTypography.bodySecondary,
                  ),
                ),
                IconButton(
                  tooltip: context.l10n.actionRefresh,
                  icon: const Icon(Icons.refresh),
                  onPressed: notifier.refresh,
                ),
              ],
            ),
          ),
          EcDataTable<Json>(
            columns: widget.columns,
            rows: state.items,
            onRowTap: widget.onRowTap,
            rowSemanticLabel: widget.rowSemanticLabel,
            minWidth: widget.minTableWidth,
          ),
          if (state.error != null)
            Padding(
              padding: const EdgeInsets.only(top: EcSpacing.md),
              child: EcInlineMessage(
                message: failureText(state.error!, context.l10n),
              ),
            ),
          if (state.hasMore)
            Padding(
              padding: const EdgeInsets.only(top: EcSpacing.md),
              child: Center(
                child: SizedBox(
                  width: 220,
                  child: EcSecondaryButton(
                    label: context.l10n.listLoadMore,
                    isLoading: state.loadingMore,
                    onPressed: notifier.loadMore,
                  ),
                ),
              ),
            ),
        ],
      ],
    );
  }
}

/// A row of stat tiles above a list. Hidden while loading or on failure:
/// the list below stays usable either way.
class SummaryStrip extends StatelessWidget {
  const SummaryStrip(this.tiles, {super.key});

  final List<(String, Object?)> tiles;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: EcSpacing.md,
      runSpacing: EcSpacing.md,
      children: [
        for (final (label, value) in tiles)
          SizedBox(
            width: 200,
            child: EcStatTile(
              value: value is num
                  ? RegionalDisplay.number(value)
                  : '${value ?? 0}',
              label: label,
            ),
          ),
      ],
    );
  }
}

/// Days from today to [iso] as "in 5 days" / "today" / "3 days ago". Pass
/// [t] (`context.l10n`) for the user's language.
String relativeDays(Object? iso, {DateTime? now, AppLocalizations? t}) {
  final at = DateTime.tryParse('${iso ?? ''}')?.toLocal();
  if (at == null) return '';
  final today = now ?? DateTime.now();
  final a = DateTime(at.year, at.month, at.day);
  final b = DateTime(today.year, today.month, today.day);
  final d = a.difference(b).inDays;
  if (d == 0) return t?.relativeToday ?? 'today';
  if (d == 1) return t?.relativeTomorrow ?? 'tomorrow';
  if (d == -1) return t?.relativeYesterday ?? 'yesterday';
  if (t != null) return d > 0 ? t.relativeInDays(d) : t.relativeDaysAgo(-d);
  return d > 0 ? 'in $d days' : '${-d} days ago';
}

/// The value as text, or a dash when there is none.
String orDash(Object? v) => v == null || '$v'.isEmpty ? '—' : '$v';
