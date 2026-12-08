import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../config/auth_ui_config.dart';
import '../../regional/l10n_context.dart';
import '../application/auth_controller.dart';
import '../application/auth_redirect.dart';
import 'auth_layout.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

/// One text field of the form, validated as the user goes:
///
/// - nothing is shown until the field has been left (or the form submitted);
/// - leaving the field validates it;
/// - once it has shown an error (or after a submit) it re-validates on every
///   change, so the error clears as soon as the value is fixed.
class _LiveField {
  _LiveField(this._pageIsCurrent) {
    focus.addListener(_onFocusChange);
  }

  /// False while the screen is being navigated away from (or is gone).
  final bool Function() _pageIsCurrent;

  final controller = TextEditingController();
  final focus = FocusNode();
  final key = GlobalKey<FormFieldState<String>>();

  /// Left at least once, or the form was submitted.
  bool touched = false;

  /// Re-validates on every change.
  bool live = false;

  /// The field has had focus since it was last left.
  bool _hadFocus = false;

  void _onFocusChange() {
    if (focus.hasFocus) {
      _hadFocus = true;
      return;
    }
    // A focus node also notifies when its properties change (route
    // transitions, rebuilds, enabling/disabling the form) without the user
    // ever being in the field: only a real "focus lost" is a blur.
    if (!_hadFocus) return;
    _hadFocus = false;
    // Leaving the screen (e.g. "Sign in") is not leaving the field.
    if (!_pageIsCurrent()) return;
    touched = true;
    validate();
  }

  void validate() {
    final ok = key.currentState?.validate() ?? true;
    if (!ok) live = true;
  }

  void onChanged() {
    if (live) validate();
  }

  /// After a full-form submit: every field now validates live.
  void markSubmitted() {
    touched = true;
    live = true;
  }

  void dispose() {
    focus
      ..removeListener(_onFocusChange)
      ..dispose();
    controller.dispose();
  }
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  late final _name = _LiveField(_isCurrent);
  late final _email = _LiveField(_isCurrent);
  late final _password = _LiveField(_isCurrent);
  late final _confirm = _LiveField(_isCurrent);
  bool _accepted = false;
  bool _showTermsError = false;
  bool _submitting = false;
  String? _error;

  List<_LiveField> get _fields => [_name, _email, _password, _confirm];

  bool _isCurrent() => mounted && (ModalRoute.of(context)?.isCurrent ?? true);

  @override
  void dispose() {
    for (final f in _fields) {
      f.dispose();
    }
    super.dispose();
  }

  void _passwordChanged() {
    _password.onChanged();
    // "Passwords match" depends on both fields: re-check the confirmation
    // once the user has been there, but never on an untouched field.
    if (_confirm.touched) _confirm.validate();
  }

  Future<void> _submit() async {
    if (_submitting) return;
    final valid = _formKey.currentState!.validate();
    for (final f in _fields) {
      f.markSubmitted();
    }
    setState(() => _showTermsError = !_accepted);
    if (!valid || !_accepted) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    final failure = await ref
        .read(authControllerProvider.notifier)
        .register(
          displayName: _name.controller.text,
          email: _email.controller.text,
          password: _password.controller.text,
        );
    if (!mounted) return;
    setState(() {
      _submitting = false;
      _error = failure?.localized(context.l10n);
    });
  }

  @override
  Widget build(BuildContext context) {
    final ui = ref.watch(authUiConfigProvider);
    final validators = AuthValidators(context.l10n);
    return AuthScaffold(
      title: context.l10n.createYourAccount,
      subtitle: ui.registrationNoteIn(context.l10n),
      footer: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(context.l10n.alreadyHaveAccount),
          TextButton(
            onPressed: _submitting ? null : () => context.go(AuthPaths.login),
            child: Text(context.l10n.signIn),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_error != null) ...[
                EcInlineMessage(message: _error!),
                const SizedBox(height: EcSpacing.lg),
              ],
              EcTextField(
                label: context.l10n.fullName,
                controller: _name.controller,
                focusNode: _name.focus,
                fieldKey: _name.key,
                autovalidateMode: AutovalidateMode.disabled,
                onChanged: (_) => _name.onChanged(),
                prefixIcon: Icons.person_outline,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.name],
                enabled: !_submitting,
                validator: validators.name,
              ),
              const SizedBox(height: EcSpacing.lg),
              EcTextField(
                label: context.l10n.email,
                controller: _email.controller,
                focusNode: _email.focus,
                fieldKey: _email.key,
                autovalidateMode: AutovalidateMode.disabled,
                onChanged: (_) => _email.onChanged(),
                prefixIcon: Icons.mail_outline,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                enabled: !_submitting,
                validator: validators.email,
              ),
              const SizedBox(height: EcSpacing.lg),
              EcPasswordField(
                controller: _password.controller,
                focusNode: _password.focus,
                fieldKey: _password.key,
                autovalidateMode: AutovalidateMode.disabled,
                onChanged: (_) => _passwordChanged(),
                enabled: !_submitting,
                textInputAction: TextInputAction.next,
                validator: validators.newPassword,
              ),
              const SizedBox(height: EcSpacing.lg),
              EcPasswordField(
                label: context.l10n.confirmPassword,
                controller: _confirm.controller,
                focusNode: _confirm.focus,
                fieldKey: _confirm.key,
                autovalidateMode: AutovalidateMode.disabled,
                onChanged: (_) => _confirm.onChanged(),
                enabled: !_submitting,
                textInputAction: TextInputAction.done,
                validator: validators.confirmPassword(_password.controller),
              ),
              const SizedBox(height: EcSpacing.md),
              CheckboxListTile(
                value: _accepted,
                onChanged: _submitting
                    ? null
                    : (v) => setState(() {
                        _accepted = v ?? false;
                        _showTermsError = false;
                      }),
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(context.l10n.acceptTerms, style: EcTypography.body),
              ),
              if (_showTermsError)
                Padding(
                  padding: const EdgeInsets.only(bottom: EcSpacing.sm),
                  child: Text(
                    context.l10n.mustAcceptTerms,
                    style: EcTypography.error,
                  ),
                ),
              const SizedBox(height: EcSpacing.sm),
              EcPrimaryButton(
                label: context.l10n.createAccount,
                isLoading: _submitting,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
