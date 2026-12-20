import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../regional/l10n_context.dart';
import '../application/auth_providers.dart';
import '../application/auth_redirect.dart';
import '../domain/account_activation.dart';
import 'auth_layout.dart';

/// The activation link a clinic shares by hand (ADR 117): lets the person
/// choose the first password of the login the clinic created for them. It
/// never signs anyone in, and a login that already has a password can only be
/// told to sign in. The e-mail address is still verified at first sign-in.
class AccountActivationPage extends ConsumerStatefulWidget {
  const AccountActivationPage({required this.token, super.key});

  final String token;

  @override
  ConsumerState<AccountActivationPage> createState() =>
      _AccountActivationPageState();
}

class _AccountActivationPageState extends ConsumerState<AccountActivationPage> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  ActivationInfo? _info;
  ActivationError? _loadError;
  String? _error;
  bool _submitting = false;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loadError = null);
    if (widget.token.isEmpty) {
      setState(() => _loadError = ActivationError.invalidLink);
      return;
    }
    try {
      final info = await ref
          .read(accountActivationApiProvider)
          .activationInfo(widget.token);
      if (mounted) setState(() => _info = info);
    } on ActivationException catch (e) {
      if (mounted) setState(() => _loadError = e.error);
    }
  }

  Future<void> _submit() async {
    if (_submitting || !_formKey.currentState!.validate()) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      await ref
          .read(accountActivationApiProvider)
          .setFirstPassword(widget.token, _password.text);
      if (mounted) setState(() => _done = true);
    } on ActivationException catch (e) {
      if (!mounted) return;
      if (e.error == ActivationError.passwordAlreadySet) {
        // someone (the owner) set it meanwhile: sign in instead
        setState(
          () => _info = ActivationInfo(
            canSetPassword: false,
            kind: _info?.kind,
            email: _info?.email,
            clinicName: _info?.clinicName,
            role: _info?.role,
          ),
        );
      } else {
        setState(() => _error = _message(e.error));
      }
    } finally {
      _password.clear();
      _confirm.clear();
      if (mounted) setState(() => _submitting = false);
    }
  }

  String _message(ActivationError e) {
    final t = context.l10n;
    return switch (e) {
      ActivationError.invalidLink => t.activateInvalid,
      ActivationError.weakPassword => t.validationPasswordLength,
      ActivationError.tooManyAttempts => t.authTooManyRequests,
      ActivationError.network => t.errorNetwork,
      _ => t.errorGeneric,
    };
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final info = _info;
    final loadError = _loadError;
    if (loadError != null) {
      return AuthScaffold(
        title: t.activateTitle,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            EcInlineMessage(message: _message(loadError)),
            if (loadError == ActivationError.network) ...[
              const SizedBox(height: EcSpacing.lg),
              EcSecondaryButton(label: t.retry, onPressed: _load),
            ],
          ],
        ),
      );
    }
    if (info == null) {
      return AuthScaffold(
        title: t.activateTitle,
        child: const Center(child: CircularProgressIndicator()),
      );
    }
    final email = info.email ?? '';
    final who = info.clinicName == null
        ? email
        : t.activateFor(email, info.clinicName!);
    if (_done || !info.canSetPassword) {
      final where = info.isPatient
          ? t.activateWherePatient
          : info.isDoctor
          ? t.activateWhereDoctor
          : null;
      return AuthScaffold(
        title: _done ? t.activateDoneTitle : t.activateTitle,
        subtitle: who,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            EcInlineMessage(
              tone: _done ? EcStatusTone.success : EcStatusTone.info,
              message: _done
                  ? t.activateDone(email)
                  : t.activateSignInExisting(email),
            ),
            if (where != null) ...[
              const SizedBox(height: EcSpacing.lg),
              Text(where, style: EcTypography.bodySecondary),
            ],
            const SizedBox(height: EcSpacing.xl),
            EcPrimaryButton(
              label: t.activateGoToSignIn,
              onPressed: () => context.go(AuthPaths.login),
            ),
          ],
        ),
      );
    }
    final validators = AuthValidators(t);
    return AuthScaffold(
      title: t.activateTitle,
      subtitle: who,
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
              Text(t.activateChoosePassword, style: EcTypography.body),
              const SizedBox(height: EcSpacing.lg),
              EcPasswordField(
                controller: _password,
                enabled: !_submitting,
                textInputAction: TextInputAction.next,
                validator: validators.newPassword,
              ),
              const SizedBox(height: EcSpacing.lg),
              EcPasswordField(
                controller: _confirm,
                label: t.confirmPassword,
                enabled: !_submitting,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
                validator: validators.confirmPassword(_password),
              ),
              const SizedBox(height: EcSpacing.xl),
              EcPrimaryButton(
                label: t.activateSubmit,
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
