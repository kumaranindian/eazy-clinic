import 'package:flutter/material.dart';

import '../tokens/ec_colors.dart';
import '../tokens/ec_dimensions.dart';
import '../tokens/ec_typography.dart';

/// One column of an [EcDataTable].
class EcTableColumn<T> {
  const EcTableColumn({
    required this.label,
    required this.cell,
    this.flex = 1,
    this.width,
    this.numeric = false,
  });

  /// Header text.
  final String label;

  /// Builds the cell for one row. Plain strings read best through
  /// [EcTableText]; chips and small stacks are fine too.
  final Widget Function(T row) cell;

  /// Share of the remaining width, used when [width] is null.
  final int flex;

  /// Fixed width in logical pixels.
  final double? width;

  /// Right-aligns header and cell (amounts, counts).
  final bool numeric;
}

/// Data table for admin lists: a tinted header row, divided rows that
/// highlight on hover and open on tap or Enter, and horizontal scrolling
/// when the window is narrower than [minWidth]. Columns are declared once
/// with [EcTableColumn], so every list in the product looks the same.
class EcDataTable<T> extends StatelessWidget {
  const EcDataTable({
    required this.columns,
    required this.rows,
    this.onRowTap,
    this.rowSemanticLabel,
    this.minWidth = 880,
    super.key,
  });

  final List<EcTableColumn<T>> columns;
  final List<T> rows;
  final ValueChanged<T>? onRowTap;

  /// What a screen reader announces for a row (defaults to its cells).
  final String Function(T row)? rowSemanticLabel;

  /// Below this width the table scrolls sideways instead of squeezing.
  final double minWidth;

  static const double _cellPadding = EcSpacing.md;

  Widget _cells(List<Widget> cells) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: EcSpacing.sm),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        for (var i = 0; i < columns.length; i++)
          _sized(
            columns[i],
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: _cellPadding / 2,
                vertical: _cellPadding,
              ),
              child: Align(
                alignment: columns[i].numeric
                    ? AlignmentDirectional.centerEnd
                    : AlignmentDirectional.centerStart,
                child: cells[i],
              ),
            ),
          ),
      ],
    ),
  );

  Widget _sized(EcTableColumn<T> c, Widget child) => c.width != null
      ? SizedBox(width: c.width, child: child)
      : Expanded(flex: c.flex, child: child);

  @override
  Widget build(BuildContext context) {
    final table = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: const BoxDecoration(
            color: EcColors.background,
            border: Border(bottom: EcBorders.standard),
          ),
          child: _cells([
            for (final c in columns)
              Semantics(
                header: true,
                child: Text(
                  c.label.toUpperCase(),
                  style: EcTypography.tableHeader,
                  textAlign: c.numeric ? TextAlign.end : TextAlign.start,
                ),
              ),
          ]),
        ),
        for (var r = 0; r < rows.length; r++)
          _Row(
            last: r == rows.length - 1,
            onTap: onRowTap == null ? null : () => onRowTap!(rows[r]),
            semanticLabel: rowSemanticLabel?.call(rows[r]),
            child: _cells([for (final c in columns) c.cell(rows[r])]),
          ),
      ],
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: EcColors.surface,
        borderRadius: EcRadii.card,
        border: Border.fromBorderSide(EcBorders.standard),
      ),
      child: ClipRRect(
        borderRadius: EcRadii.card,
        child: LayoutBuilder(
          builder: (context, box) => box.maxWidth >= minWidth
              ? table
              : Scrollbar(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(width: minWidth, child: table),
                  ),
                ),
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.child,
    required this.last,
    this.onTap,
    this.semanticLabel,
  });

  final Widget child;
  final bool last;
  final VoidCallback? onTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final row = DecoratedBox(
      decoration: BoxDecoration(
        border: last ? null : const Border(bottom: EcBorders.standard),
      ),
      child: child,
    );
    if (onTap == null) return row;
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          hoverColor: EcColors.infoBackground.withValues(alpha: 0.5),
          child: row,
        ),
      ),
    );
  }
}

/// A table cell: a primary line with an optional secondary line beneath
/// (an id, a code, a relative date). Long text is cut with an ellipsis and
/// stays readable in full through the tooltip.
class EcTableText extends StatelessWidget {
  const EcTableText(
    this.text, {
    this.secondary,
    this.strong = false,
    this.secondaryTone,
    super.key,
  });

  final String text;
  final String? secondary;
  final bool strong;

  /// Colour for [secondary], e.g. [EcColors.warning] for "Overdue".
  final Color? secondaryTone;

  @override
  Widget build(BuildContext context) {
    final main = Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: strong
          ? EcTypography.tableCell.copyWith(fontWeight: FontWeight.w600)
          : EcTypography.tableCell,
    );
    final content = secondary == null
        ? main
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              main,
              Text(
                secondary!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: EcTypography.helper.copyWith(color: secondaryTone),
              ),
            ],
          );
    return Tooltip(
      message: secondary == null ? text : '$text\n$secondary',
      waitDuration: const Duration(milliseconds: 600),
      excludeFromSemantics: true,
      child: content,
    );
  }
}
