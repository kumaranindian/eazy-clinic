import 'dart:async';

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
    this.allLabel = 'All',
    super.width,
    super.yieldsTo,
  });

  /// (wire value, label).
  final List<(String, String)> options;
  final String allLabel;
}

/// Free text sent after typing pauses (exact ids, action codes).
class TextFilter extends TableFilter {
  const TextFilter(
    super.label,
    super.param, {
    this.hint,
    super.width,
    super.yieldsTo,
  });

  final String? hint;
}

/// The date-range filter: which field it applies to, if the API offers a
/// choice (`dateField`), and its label.
class DateFilter {
  const DateFilter({this.label = 'Date range', this.fields = const []});

  final String label;

  /// (wire value of `dateField`, label); the first is the default. Empty
  /// when the list has a single date field.
  final List<(String, String)> fields;
}

/// Admin list screen with a header, an optional summary strip, a filter bar
/// (date range, choices, text), a column table and cursor paging.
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
    this.noun = 'records',
    this.nounOne = 'record',
    this.now,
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

  /// Plural noun for the result line ("plans", "entries").
  final String noun;

  /// Singular of [noun] ("plan", "entry").
  final String nounOne;

  /// Today, for date presets (tests).
  final DateTime? now;

  @override
  ConsumerState<TableListScreen> createState() => _TableListScreenState();
}

class _TableListScreenState extends ConsumerState<TableListScreen> {
  final Map<String, String> _values = {};
  final Map<String, TextEditingController> _text = {};
  Timer? _debounce;
  DateTimeRange? _range;
  String? _dateField;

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
    final Widget field = switch (f) {
      ChoiceFilter() => EcDropdown<String?>(
        key: ValueKey('filter-${f.param}'),
        label: f.label,
        items: [null, for (final o in f.options) o.$1],
        value: off ? null : _values[f.param],
        itemLabel: (v) =>
            v == null ? f.allLabel : f.options.firstWhere((o) => o.$1 == v).$2,
        disabledText: off ? 'Not combined with the filter beside it' : null,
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

  @override
  Widget build(BuildContext context) {
    final query = _query();
    final state = ref.watch(pagedListProvider(query));
    final notifier = ref.read(pagedListProvider(query).notifier);
    final date = widget.dateFilter;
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
        EcCard(
          child: Wrap(
            spacing: EcSpacing.md,
            runSpacing: EcSpacing.md,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (date != null && date.fields.isNotEmpty)
                SizedBox(
                  width: 150,
                  child: EcDropdown<String>(
                    key: const ValueKey('filter-dateField'),
                    label: 'Date of',
                    items: [for (final f in date.fields) f.$1],
                    value: _dateField,
                    itemLabel: (v) =>
                        date.fields.firstWhere((f) => f.$1 == v).$2,
                    onChanged: (v) =>
                        setState(() => _dateField = v ?? _dateField),
                  ),
                ),
              if (date != null)
                SizedBox(
                  width: 240,
                  child: EcDateRangeFilter(
                    key: const ValueKey('filter-dates'),
                    label: date.label,
                    value: _range,
                    now: widget.now,
                    onChanged: (r) => setState(() => _range = r),
                  ),
                ),
              for (final f in widget.filters) _filter(f),
              if (_filtered)
                TextButton.icon(
                  onPressed: _clear,
                  icon: const Icon(Icons.filter_alt_off_outlined),
                  label: const Text('Clear filters'),
                ),
            ],
          ),
        ),
        const SizedBox(height: EcSpacing.lg),
        if (state.loading)
          const Padding(
            padding: EdgeInsets.all(EcSpacing.xxl),
            child: EcLoadingIndicator(),
          )
        else if (state.error != null && state.items.isEmpty)
          EcErrorState(
            title: state.error!.code?.httpStatus == 403
                ? 'Not permitted'
                : 'Could not load this list',
            message: state.error!.displayMessage,
            onRetry: state.error!.code?.httpStatus == 403
                ? null
                : notifier.refresh,
          )
        else if (state.items.isEmpty)
          _filtered
              ? EcEmptyState(
                  icon: Icons.filter_alt_off_outlined,
                  title: 'No matching ${widget.noun}',
                  message:
                      'Nothing matches these filters. Widen the date range or clear the filters.',
                  actionLabel: 'Clear filters',
                  onAction: _clear,
                )
              : EcEmptyState(
                  title: widget.emptyTitle,
                  message: widget.emptyMessage,
                )
        else ...[
          Padding(
            padding: const EdgeInsets.only(bottom: EcSpacing.sm),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    state.hasMore
                        ? 'Showing the first ${state.items.length} ${widget.noun}'
                        : state.items.length == 1
                        ? '1 ${widget.nounOne}'
                        : '${state.items.length} ${widget.noun}',
                    style: EcTypography.bodySecondary,
                  ),
                ),
                IconButton(
                  tooltip: 'Refresh',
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
              child: EcInlineMessage(message: failureText(state.error!)),
            ),
          if (state.hasMore)
            Padding(
              padding: const EdgeInsets.only(top: EcSpacing.md),
              child: Center(
                child: SizedBox(
                  width: 220,
                  child: EcSecondaryButton(
                    label: 'Load more',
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
            child: EcStatTile(value: '${value ?? 0}', label: label),
          ),
      ],
    );
  }
}

/// Days from today to [iso] as "in 5 days" / "today" / "3 days ago".
String relativeDays(Object? iso, {DateTime? now}) {
  final at = DateTime.tryParse('${iso ?? ''}')?.toLocal();
  if (at == null) return '';
  final today = now ?? DateTime.now();
  final a = DateTime(at.year, at.month, at.day);
  final b = DateTime(today.year, today.month, today.day);
  final d = a.difference(b).inDays;
  if (d == 0) return 'today';
  if (d == 1) return 'tomorrow';
  if (d == -1) return 'yesterday';
  return d > 0 ? 'in $d days' : '${-d} days ago';
}

/// The value as text, or a dash when there is none.
String orDash(Object? v) => v == null || '$v'.isEmpty ? '—' : '$v';
