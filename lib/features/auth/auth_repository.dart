import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/supabase/vybe_supabase.dart';

class AuthRepository {
  SupabaseClient get _client {
    final client = VybeSupabase.client;
    if (client == null) throw StateError('VYBE backend is not configured.');
    return client;
  }

  User? get currentUser => VybeSupabase.client?.auth.currentUser;

  Future<void> signUp({
    required String email,
    required String password,
    required String username,
    required String displayName,
  }) async {
    final handle = username.trim().toLowerCase().replaceAll('@', '');
    if (!RegExp(r'^[a-z0-9_]{3,24}$').hasMatch(handle)) {
      throw const AuthException('Username must be 3–24 characters using letters, numbers or underscores.');
    }
    await _client.auth.signUp(
      email: email.trim(),
      password: password,
      data: {'username': handle, 'display_name': displayName.trim()},
    );
  }

  Future<void> signIn({required String email, required String password}) async {
    await _client.auth.signInWithPassword(email: email.trim(), password: password);
  }

  Future<void> signOut() => _client.auth.signOut();
}
