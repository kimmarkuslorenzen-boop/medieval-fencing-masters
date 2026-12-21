import 'package:hema_app/auth/auth_constants.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Thin wrapper around Supabase Auth. The app stays usable when [client]
/// is null (local-only / offline anonymous mode).
class AuthService {
  AuthService(this._client);

  final SupabaseClient? _client;

  bool get isAvailable => _client != null;

  User? get currentUser => _client?.auth.currentUser;

  Session? get currentSession => _client?.auth.currentSession;

  bool get isLoggedIn => currentUser != null;

  Stream<AuthState> authStateChanges() {
    final client = _client;
    if (client == null) return const Stream.empty();
    return client.auth.onAuthStateChange;
  }

  Future<AuthResponse> signInWithPassword({
    required String email,
    required String password,
  }) {
    return _require.auth.signInWithPassword(email: email, password: password);
  }

  Future<AuthResponse> signUp({
    required String email,
    required String password,
  }) {
    return _require.auth.signUp(
      email: email,
      password: password,
      emailRedirectTo: kAuthRedirectUrl,
    );
  }

  Future<void> signInWithMagicLink({required String email}) {
    return _require.auth.signInWithOtp(
      email: email,
      emailRedirectTo: kAuthRedirectUrl,
    );
  }

  Future<void> resetPassword({required String email}) {
    return _require.auth.resetPasswordForEmail(
      email,
      redirectTo: kAuthRedirectUrl,
    );
  }

  Future<UserResponse> updatePassword({required String password}) {
    return _require.auth.updateUser(UserAttributes(password: password));
  }

  Future<void> signOut() => _require.auth.signOut();

  /// Ends the session on this device only (other devices stay signed in),
  /// e.g. one left over from a build that still showed the account UI.
  Future<void> signOutLocal() async {
    final client = _client;
    if (client == null || client.auth.currentSession == null) return;
    await client.auth.signOut(scope: SignOutScope.local);
  }

  SupabaseClient get _require {
    final client = _client;
    if (client == null) {
      throw StateError('supabase-not-configured');
    }
    return client;
  }
}
