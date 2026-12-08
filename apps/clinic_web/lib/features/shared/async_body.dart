import 'package:app_core/app_core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Loading / error (with retry) / data rendering for an [AsyncValue].
class AsyncBody<T> extends StatelessWidget {
  const AsyncBody({
    required this.value,
    required this.onRetry,
    required this.builder,
    super.key,
  });

  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(T data) builder;

  @override
  Widget build(BuildContext context) {
    return value.when(
      loading: () => const EcLoadingIndicator(),
      error: (e, _) => EcErrorState(
        title: e is ApiFailure && e.code?.httpStatus == 403
            ? context.l10n.commonNotPermitted
            : context.l10n.commonCouldNotLoadPage,
        message: e is ApiFailure
            ? e.displayMessage
            : context.l10n.commonPleaseTryAgain,
        onRetry: e is ApiFailure && e.code?.httpStatus == 403 ? null : onRetry,
      ),
      data: builder,
    );
  }
}

/// Shows an [ApiFailure] (including field issues) as an inline message.
/// Pass [t] (`context.l10n`) for the fallback text in the user's language;
/// the server's own messages are shown as sent.
String failureText(Object error, [AppLocalizations? t]) {
  if (error is! ApiFailure) {
    return t?.commonSomethingWentWrong ??
        'Something went wrong. Please try again.';
  }
  if (error.issues.isEmpty) return error.displayMessage;
  return '${error.displayMessage} ${error.issues.map((i) => '${i.field}: ${i.message}').join(' · ')}';
}
