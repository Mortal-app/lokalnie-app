import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/email_auth_service.dart';
import '../services/google_auth_service.dart';
import '../theme/widzew_ui.dart';

class AccountSection extends StatefulWidget {
  final bool isAnonymous;
  final String email;
  final String currentDisplayName;
  final VoidCallback? onSessionChanged;
  final ValueChanged<String>? onDisplayName;

  const AccountSection({
    super.key,
    required this.isAnonymous,
    this.email = '',
    this.currentDisplayName = '',
    this.onSessionChanged,
    this.onDisplayName,
  });

  @override
  State<AccountSection> createState() => _AccountSectionState();
}

class _AccountSectionState extends State<AccountSection> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _name = TextEditingController();
  var _busy = false;
  var _obscure = true;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _name.dispose();
    super.dispose();
  }

  Future<void> _run(Future<AuthActionResult> Function() action) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final result = await action();
    if (!mounted) return;
    setState(() {
      _busy = false;
      _error = result.ok ? null : result.message;
    });
    if (!result.ok) return;
    if (result.displayName.isNotEmpty) {
      widget.onDisplayName?.call(result.displayName);
    }
    widget.onSessionChanged?.call();
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(result.message)));
  }

  Future<void> _register() {
    return _run(
      () => EmailAuthService.register(
        email: _email.text,
        password: _password.text,
        displayName: _name.text.trim().isEmpty
            ? widget.currentDisplayName
            : _name.text,
      ),
    );
  }

  Future<void> _signIn() {
    return _run(
      () => EmailAuthService.signIn(
        email: _email.text,
        password: _password.text,
      ),
    );
  }

  Future<void> _signInGoogle() => _run(GoogleAuthService.signIn);

  Future<void> _signOut() {
    return _run(() async {
      await GoogleAuthService.signOutSilently();
      return EmailAuthService.signOut();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final signedIn = !widget.isAnonymous && widget.email.isNotEmpty;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Material(
        key: const ValueKey('account-section'),
        color: theme.colorScheme.surfaceContainerHighest,
        shape: WidzewUi.shape,
        child: Padding(
          padding: WidzewUi.insetsWide,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                context.tr('accountTitle'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                signedIn
                    ? context.tr('accountSignedIn', {'email': widget.email})
                    : context.tr('accountGuest'),
                key: const ValueKey('account-status'),
                style: theme.textTheme.bodyMedium,
              ),
              if (!signedIn) ...[
                const SizedBox(height: 4),
                Text(
                  context.tr('accountGuestHint'),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  key: const ValueKey('account-google-button'),
                  onPressed: _busy ? null : () => unawaited(_signInGoogle()),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 22,
                          height: 22,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xFF4285F4)),
                          ),
                          child: const Text(
                            'G',
                            style: TextStyle(
                              color: Color(0xFF4285F4),
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                              height: 1,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(context.tr('accountGoogle')),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        context.tr('accountOrEmail'),
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  key: const ValueKey('account-email-field'),
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: context.tr('accountEmail'),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  key: const ValueKey('account-password-field'),
                  controller: _password,
                  obscureText: _obscure,
                  autofillHints: const [AutofillHints.password],
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: context.tr('accountPassword'),
                    suffixIcon: IconButton(
                      tooltip: _obscure
                          ? context.tr('accountShowPassword')
                          : context.tr('accountHidePassword'),
                      onPressed: () => setState(() => _obscure = !_obscure),
                      icon: Icon(
                        _obscure
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  key: const ValueKey('account-name-field'),
                  controller: _name,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                    labelText: context.tr('accountDisplayName'),
                  ),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _error!,
                    key: const ValueKey('account-error'),
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
                ],
                const SizedBox(height: 12),
                FilledButton(
                  key: const ValueKey('account-register-button'),
                  onPressed: _busy ? null : () => unawaited(_register()),
                  child: Text(context.tr('accountRegister')),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  key: const ValueKey('account-login-button'),
                  onPressed: _busy ? null : () => unawaited(_signIn()),
                  child: Text(context.tr('accountLogin')),
                ),
              ] else ...[
                if (_error != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _error!,
                    key: const ValueKey('account-error'),
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
                ],
                const SizedBox(height: 12),
                OutlinedButton(
                  key: const ValueKey('account-logout-button'),
                  onPressed: _busy ? null : () => unawaited(_signOut()),
                  child: Text(context.tr('accountLogout')),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
