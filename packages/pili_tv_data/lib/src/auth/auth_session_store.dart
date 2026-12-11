import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/auth_session.dart';

/// Offline persistence for the signed-in session.
abstract class AuthSessionStore {
  Future<AuthSession> read();

  Future<void> write(AuthSession session);

  Future<void> clear();
}

/// Keeps the session JSON in [SharedPreferences].
///
/// A malformed or unreadable entry degrades to a guest session instead of
/// throwing, so a corrupt store can never brick the account screen.
@LazySingleton(as: AuthSessionStore)
class PrefsAuthSessionStore implements AuthSessionStore {
  static const String _key = 'pili_tv.auth_session';

  @override
  Future<AuthSession> read() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? raw = prefs.getString(_key);
      if (raw == null || raw.isEmpty) {
        return AuthSessionX.guest;
      }
      final Object? decoded = jsonDecode(raw);
      if (decoded is! Map) {
        return AuthSessionX.guest;
      }
      return AuthSession.fromJson(Map<String, Object?>.from(decoded));
    } catch (_) {
      return AuthSessionX.guest;
    }
  }

  @override
  Future<void> write(AuthSession session) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, jsonEncode(session.toJson()));
    } catch (_) {
      // Losing persistence only costs one re-login; never fail the flow.
    }
  }

  @override
  Future<void> clear() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove(_key);
    } catch (_) {
      // Ignore: the in-memory session is cleared by the caller regardless.
    }
  }
}
