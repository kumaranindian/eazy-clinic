import 'package:flutter/material.dart';

import '../tokens/ec_dimensions.dart';
import '../tokens/ec_typography.dart';
import 'ec_texts.dart';

/// The footer of a paged table: "Showing 21–40 of 135 patients" and
/// first / previous / next controls with the page number.
///
/// Works with cursor paging: [total] may be unknown (null), and moving
/// forward is allowed while [hasNext] is true.
class EcPagination extends StatelessWidget {
  const EcPagination({
    required this.page,
    required this.pageSize,
    required this.shown,
    required this.hasNext,
    required this.onPage,
    this.total,
    this.noun,
    this.busy = false,
    super.key,
  });

  /// Current page, from 1.
  final int page;
  final int pageSize;

  /// Rows on the current page.
  final int shown;
  final bool hasNext;

  /// All matching rows, when the server counted them.
  final int? total;

  /// Called with the page to show.
  final ValueChanged<int> onPage;

  /// Plural noun of the rows ("patients"); defaults to "records".
  final String? noun;

  /// A page is loading: the controls wait.
  final bool busy;

  int? get pageCount =>
      total == null ? null : (total! / pageSize).ceil().clamp(1, 1 << 30);

  @override
  Widget build(BuildContext context) {
    final from = shown == 0 ? 0 : (page - 1) * pageSize + 1;
    final to = (page - 1) * pageSize + shown;
    final texts = EcTexts.of(context);
    final range = texts.showingRange(from, to, total, noun ?? texts.records);
    final pages = pageCount;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: EcSpacing.sm),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        runSpacing: EcSpacing.xs,
        children: [
          Semantics(
            liveRegion: true,
            child: Text(
              range,
              key: const Key('pagination-range'),
              style: EcTypography.bodySecondary,
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: texts.firstPage,
                icon: const Icon(Icons.first_page),
                onPressed: page > 1 && !busy ? () => onPage(1) : null,
              ),
              IconButton(
                key: const Key('pagination-previous'),
                tooltip: texts.previousPage,
                icon: const Icon(Icons.chevron_left),
                onPressed: page > 1 && !busy ? () => onPage(page - 1) : null,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: EcSpacing.sm),
                child: Text(
                  texts.pageLabel(page, pages),
                  key: const Key('pagination-page'),
                  style: EcTypography.bodyStrong,
                ),
              ),
              IconButton(
                key: const Key('pagination-next'),
                tooltip: texts.nextPage,
                icon: const Icon(Icons.chevron_right),
                onPressed: hasNext && !busy ? () => onPage(page + 1) : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
