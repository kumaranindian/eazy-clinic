import 'package:flutter/material.dart';

import '../tokens/ec_colors.dart';
import '../tokens/ec_dimensions.dart';

/// A named, ready-made date range ("Last 7 days").
typedef EcDateRangePreset = ({String label, DateTimeRange range});

/// Date-range filter for lists and reports: a field that opens quick presets
/// (today, last 7 / 30 days, this / last month) and a calendar for a custom
/// range. The value is whole calendar days in the device's zone, both ends
/// inclusive; `null` means any time. Callers turn it into API instants.
class EcDateRangeFilter extends StatelessWidget {
  const EcDateRangeFilter({
    required this.value,
    required this.onChanged,
    this.label = 'Date range',
    this.anyLabel = 'Any time',
    this.firstDate,
    this.lastDate,
    this.now,
    super.key,
  });

  final DateTimeRange? value;
  final ValueChanged<DateTimeRange?> onChanged;
  final String label;
  final String anyLabel;

  /// Bounds of the custom-range calendar (default: 2020 to a year ahead).
  final DateTime? firstDate;
  final DateTime? lastDate;

  /// Today, for presets; defaults to the clock (tests pass a fixed day).
  final DateTime? now;

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Presets relative to [now], newest-first periods ending today.
  static List<EcDateRangePreset> presets(DateTime now) {
    final today = _day(now);
    DateTimeRange back(int days) => DateTimeRange(
      start: today.subtract(Duration(days: days - 1)),
      end: today,
    );
    final monthStart = DateTime(today.year, today.month);
    final lastMonthStart = DateTime(today.year, today.month - 1);
    return [
      (label: 'Today', range: DateTimeRange(start: today, end: today)),
      (
        label: 'Yesterday',
        range: DateTimeRange(
          start: today.subtract(const Duration(days: 1)),
          end: today.subtract(const Duration(days: 1)),
        ),
      ),
      (label: 'Last 7 days', range: back(7)),
      (label: 'Last 30 days', range: back(30)),
      (
        label: 'This month',
        range: DateTimeRange(start: monthStart, end: today),
      ),
      (
        label: 'Last month',
        range: DateTimeRange(
          start: lastMonthStart,
          end: monthStart.subtract(const Duration(days: 1)),
        ),
      ),
      (label: 'Last 12 months', range: back(365)),
    ];
  }

  String _describe(BuildContext context, DateTime today) {
    final v = value;
    if (v == null) return anyLabel;
    for (final p in presets(today)) {
      if (p.range == v) return p.label;
    }
    final l = MaterialLocalizations.of(context);
    // formatMediumDate has no year ("Fri, Oct 9"); a filter must show it.
    String withYear(DateTime d) => '${l.formatShortMonthDay(d)}, ${d.year}';
    if (v.start == v.end) return withYear(v.start);
    return v.start.year == v.end.year
        ? '${l.formatShortMonthDay(v.start)} – ${withYear(v.end)}'
        : '${withYear(v.start)} – ${withYear(v.end)}';
  }

  Future<void> _custom(BuildContext context, DateTime today) async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: firstDate ?? DateTime(2020),
      lastDate: lastDate ?? DateTime(today.year + 1, 12, 31),
      initialDateRange: value,
      currentDate: today,
    );
    if (picked != null) {
      onChanged(
        DateTimeRange(start: _day(picked.start), end: _day(picked.end)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final today = _day(now ?? DateTime.now());
    final text = _describe(context, today);
    return PopupMenuButton<Object>(
      tooltip: '$label: $text',
      position: PopupMenuPosition.under,
      onSelected: (choice) {
        if (choice == #custom) {
          _custom(context, today);
        } else if (choice == #any) {
          onChanged(null);
        } else if (choice is DateTimeRange) {
          onChanged(choice);
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(value: #any, child: Text(anyLabel)),
        const PopupMenuDivider(),
        for (final p in presets(today))
          PopupMenuItem(value: p.range, child: Text(p.label)),
        const PopupMenuDivider(),
        const PopupMenuItem(
          value: #custom,
          child: Row(
            children: [
              Icon(Icons.date_range_outlined, size: EcIconSizes.sm),
              SizedBox(width: EcSpacing.sm),
              Text('Custom range…'),
            ],
          ),
        ),
      ],
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: const Icon(
            Icons.calendar_month_outlined,
            size: EcIconSizes.md,
            color: EcColors.textSecondary,
          ),
          suffixIcon: value == null
              ? const Icon(Icons.arrow_drop_down)
              : IconButton(
                  tooltip: 'Clear dates',
                  icon: const Icon(Icons.close, size: EcIconSizes.sm),
                  onPressed: () => onChanged(null),
                ),
        ),
        // Same text style as a dropdown's value, so filters line up.
        child: Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}
