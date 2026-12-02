import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/auth/auth_service.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/own/own_sources_io.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AccountScreen extends ConsumerStatefulWidget {
  const AccountScreen({super.key});

  @override
  ConsumerState<AccountScreen> createState() => _AccountScreenState();
}

enum _AuthMode { login, register, magic, forgot, recovery }

class _AccountScreenState extends ConsumerState<AccountScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _password2 = TextEditingController();
  _AuthMode _mode = _AuthMode.login;
  bool _busy = false;
  String? _message;
  bool _messageIsError = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _password2.dispose();
    super.dispose();
  }

  AuthService get _auth => ref.read(authServiceProvider);

  Future<void> _run(Future<void> Function() action, String success) async {
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      await action();
      if (!mounted) return;
      setState(() {
        _message = success;
        _messageIsError = false;
      });
      ref.invalidate(trainingSessionsProvider);
      await ref.read(trainingSyncControllerProvider.notifier).sync();
    } on AuthException catch (e) {
      if (!mounted) return;
      setState(() {
        _message = e.message;
        _messageIsError = true;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _message = e.toString();
        _messageIsError = true;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(currentUserProvider);
    final authState = ref.watch(authStateProvider).asData?.value;
    final recovery = authState?.event == AuthChangeEvent.passwordRecovery;
    final mode = recovery ? _AuthMode.recovery : _mode;
    final sync = ref.watch(trainingSyncControllerProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.accountTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (!_auth.isAvailable)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(l10n.configMissing),
            ),
          if (user != null) ...[
            ListTile(
              leading: const Icon(Icons.person),
              title: Text(user.email ?? user.id),
              subtitle: Text(l10n.authSignedIn),
            ),
            sync.when(
              loading: () => Text(l10n.trainingSyncInProgress),
              error: (e, _) => Text('${l10n.trainingSyncFailed}: $e'),
              data: (report) {
                if (report == null) return const SizedBox.shrink();
                if (report.error != null) {
                  return Text('${l10n.trainingSyncFailed}: ${report.error}');
                }
                return Text(
                  l10n.trainingSyncDone(report.uploaded, report.downloaded),
                );
              },
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: _busy
                  ? null
                  : () => ref
                        .read(trainingSyncControllerProvider.notifier)
                        .sync(),
              icon: const Icon(Icons.sync),
              label: Text(l10n.syncNow),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _busy
                  ? null
                  : () => _run(() => _auth.signOut(), l10n.authSignedOut),
              icon: const Icon(Icons.logout),
              label: Text(l10n.logout),
            ),
            if (mode == _AuthMode.recovery) ...[
              const SizedBox(height: 24),
              Text(
                l10n.newPasswordLabel,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              TextField(
                controller: _password,
                obscureText: true,
                decoration: InputDecoration(labelText: l10n.passwordLabel),
              ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: _busy
                    ? null
                    : () => _run(() async {
                        await _auth.updatePassword(password: _password.text);
                      }, l10n.passwordUpdated),
                child: Text(l10n.savePassword),
              ),
            ],
          ] else ...[
            SegmentedButton<_AuthMode>(
              segments: [
                ButtonSegment(value: _AuthMode.login, label: Text(l10n.login)),
                ButtonSegment(
                  value: _AuthMode.register,
                  label: Text(l10n.register),
                ),
                ButtonSegment(
                  value: _AuthMode.magic,
                  label: Text(l10n.magicLink),
                ),
              ],
              selected: {mode == _AuthMode.recovery ? _AuthMode.login : mode},
              onSelectionChanged: _busy
                  ? null
                  : (s) => setState(() {
                      _mode = s.first;
                      _message = null;
                    }),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              decoration: InputDecoration(labelText: l10n.emailLabel),
            ),
            if (mode == _AuthMode.login ||
                mode == _AuthMode.register ||
                mode == _AuthMode.recovery) ...[
              const SizedBox(height: 8),
              TextField(
                controller: _password,
                obscureText: true,
                autofillHints: const [AutofillHints.password],
                decoration: InputDecoration(labelText: l10n.passwordLabel),
              ),
            ],
            if (mode == _AuthMode.register) ...[
              const SizedBox(height: 8),
              TextField(
                controller: _password2,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: l10n.passwordConfirmLabel,
                ),
              ),
            ],
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _busy ? null : () => _submit(l10n, mode),
              child: _busy
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(_submitLabel(l10n, mode)),
            ),
            if (mode == _AuthMode.login)
              TextButton(
                onPressed: _busy
                    ? null
                    : () => setState(() => _mode = _AuthMode.forgot),
                child: Text(l10n.forgotPassword),
              ),
            if (mode == _AuthMode.forgot)
              TextButton(
                onPressed: () => setState(() => _mode = _AuthMode.login),
                child: Text(l10n.login),
              ),
          ],
          if (_message != null) ...[
            const SizedBox(height: 16),
            Text(
              _message!,
              style: TextStyle(
                color: _messageIsError
                    ? Theme.of(context).colorScheme.error
                    : Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
          const SizedBox(height: 24),
          Text(
            l10n.authOfflineHint,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 24),
          const Divider(),
          Text(
            '${l10n.dataSection} · ${l10n.importExportTitle}',
            key: const Key('account-data-section'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          const Card(child: ImportExportTiles()),
        ],
      ),
    );
  }

  String _submitLabel(AppLocalizations l10n, _AuthMode mode) {
    return switch (mode) {
      _AuthMode.login => l10n.login,
      _AuthMode.register => l10n.register,
      _AuthMode.magic => l10n.sendMagicLink,
      _AuthMode.forgot => l10n.sendResetEmail,
      _AuthMode.recovery => l10n.savePassword,
    };
  }

  Future<void> _submit(AppLocalizations l10n, _AuthMode mode) async {
    final email = _email.text.trim();
    final password = _password.text;
    switch (mode) {
      case _AuthMode.login:
        await _run(
          () => _auth.signInWithPassword(email: email, password: password),
          l10n.loginSuccess,
        );
      case _AuthMode.register:
        if (password != _password2.text) {
          setState(() {
            _message = l10n.passwordMismatch;
            _messageIsError = true;
          });
          return;
        }
        await _run(
          () => _auth.signUp(email: email, password: password),
          l10n.registerSuccess,
        );
      case _AuthMode.magic:
        await _run(
          () => _auth.signInWithMagicLink(email: email),
          l10n.magicLinkSent,
        );
      case _AuthMode.forgot:
        await _run(
          () => _auth.resetPassword(email: email),
          l10n.resetEmailSent,
        );
      case _AuthMode.recovery:
        await _run(
          () => _auth.updatePassword(password: password),
          l10n.passwordUpdated,
        );
    }
  }
}
