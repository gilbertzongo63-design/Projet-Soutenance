import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/auth_models.dart';

class AuthController extends ChangeNotifier {
  static const String _rememberMeKey = 'remember_me';
  static const String _authUserKey = 'auth_user';

  AuthUser? _currentUser;

  AuthUser? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;

  Future<void> restoreSession() async {
    final preferences = await SharedPreferences.getInstance();
    final shouldRemember = preferences.getBool(_rememberMeKey) ?? false;
    final storedUser = preferences.getString(_authUserKey);

    if (!shouldRemember || storedUser == null || storedUser.isEmpty) {
      _currentUser = null;
      notifyListeners();
      return;
    }

    final json = jsonDecode(storedUser) as Map<String, dynamic>;
    _currentUser = AuthUser.fromJson(json);
    notifyListeners();
  }

  Future<void> signIn(
    AuthUser user, {
    required bool persistSession,
  }) async {
    _currentUser = user;
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(_rememberMeKey, persistSession);
    if (persistSession) {
      await preferences.setString(
        _authUserKey,
        jsonEncode({
          'user_id': user.userId,
          'full_name': user.fullName,
          'email': user.email,
          'message': user.message,
        }),
      );
    } else {
      await preferences.remove(_authUserKey);
    }
    notifyListeners();
  }

  Future<void> signOut() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_rememberMeKey);
    await preferences.remove(_authUserKey);

    _currentUser = null;
    notifyListeners();
  }
}
