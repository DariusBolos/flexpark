import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthUser {
  AuthUser({required this.email, required this.username, required this.password});

  final String email;
  final String username;
  final String password;

  Map<String, String> toMap() => {
        'email': email,
        'username': username,
        'password': password,
      };

  factory AuthUser.fromMap(Map<String, dynamic> map) {
    return AuthUser(
      email: (map['email'] as String).trim(),
      username: ((map['username'] ?? map['displayName']) as String? ?? '').trim(),
      password: (map['password'] as String? ?? '').trim(),
    );
  }
}

class AuthService extends ChangeNotifier {
  AuthService();

  static const _usersKey = 'auth_users';
  static const _currentUserKey = 'auth_current_user';
  static const _acceptedTermsKey = 'accepted_terms_emails';

  late SharedPreferences _prefs;
  bool _initialized = false;
  final List<AuthUser> _users = [
    AuthUser(email: 'demo@flexpark.app', username: 'DemoDriver', password: 'password123'),
  ];
  AuthUser? _currentUser;
  final Set<String> _acceptedTermsEmails = {};

  AuthUser? get currentUser => _currentUser;
  List<AuthUser> get users => List.unmodifiable(_users);
  bool get isLoggedIn => _currentUser != null;

  bool hasAcceptedTerms(String email) => _acceptedTermsEmails.contains(email.toLowerCase());

  Future<void> acceptTerms() async {
    if (_currentUser == null) return;
    _acceptedTermsEmails.add(_currentUser!.email.toLowerCase());
    await _persistAcceptedTerms();
    notifyListeners();
  }

  Future<void> init() async {
    if (_initialized) return;
    _prefs = await SharedPreferences.getInstance();
    _loadUsers();
    _loadAcceptedTerms();
    _loadCurrentUser();
    _initialized = true;
  }

  Future<bool> login({required String email, required String password}) async {
    await init();
    AuthUser? match;
    for (final user in _users) {
      if (user.email.toLowerCase() == email.trim().toLowerCase()) {
        match = user;
        break;
      }
    }
    if (match == null || match.password != password) return false;
    _currentUser = match;
    await _persistCurrentUser();
    notifyListeners();
    return true;
  }

  Future<bool> signup({required String email, required String username, required String password}) async {
    await init();
    final normalizedEmail = email.trim().toLowerCase();
    final exists = _users.any((u) => u.email.toLowerCase() == normalizedEmail);
    if (exists) return false;
    final user = AuthUser(
      email: email.trim(),
      username: username.trim(),
      password: password.trim(),
    );
    _users.add(user);
    await _persistUsers();
    _currentUser = user;
    await _persistCurrentUser();
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    await init();
    _currentUser = null;
    await _prefs.remove(_currentUserKey);
    notifyListeners();
  }

  void _loadUsers() {
    final saved = _prefs.getString(_usersKey);
    if (saved != null) {
      final decoded = jsonDecode(saved) as List<dynamic>;
      _users
        ..clear()
        ..addAll(decoded.map((e) => AuthUser.fromMap(e as Map<String, dynamic>)).where((u) => u.email.isNotEmpty));
      if (_users.isEmpty) {
        _users.add(AuthUser(email: 'demo@flexpark.app', username: 'DemoDriver', password: 'password123'));
      }
    }
  }

  void _loadCurrentUser() {
    final saved = _prefs.getString(_currentUserKey);
    if (saved != null) {
      final map = jsonDecode(saved) as Map<String, dynamic>;
      _currentUser = AuthUser.fromMap(map);
    }
  }

  void _loadAcceptedTerms() {
    final saved = _prefs.getStringList(_acceptedTermsKey);
    if (saved != null) {
      _acceptedTermsEmails
        ..clear()
        ..addAll(saved.map((e) => e.toLowerCase()));
    }
  }

  Future<void> _persistUsers() async {
    final encoded = jsonEncode(_users.map((u) => u.toMap()).toList());
    await _prefs.setString(_usersKey, encoded);
  }

  Future<void> _persistCurrentUser() async {
    final encoded = jsonEncode(_currentUser?.toMap());
    await _prefs.setString(_currentUserKey, encoded);
  }

  Future<void> _persistAcceptedTerms() async {
    await _prefs.setStringList(_acceptedTermsKey, _acceptedTermsEmails.toList());
  }
}
