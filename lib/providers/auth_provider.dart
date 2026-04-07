import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/app_user.dart';
import '../services/auth/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider({required this.auth}) {
    _sub = auth.authStateChanges().listen((u) {
      _user = u;
      notifyListeners();
    });
  }

  final AuthService auth;
  StreamSubscription<AppUser?>? _sub;

  AppUser? _user;
  bool _busy = false;
  String? _error;

  AppUser? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get busy => _busy;
  String? get error => _error;

  Future<void> refresh() async {
    _user = await auth.currentUser();
    notifyListeners();
  }

  Future<void> signInWithEmail(String email, String password) async {
    await _run(() async => auth.signInWithEmail(email, password));
  }

  Future<void> signUpWithEmail(String email, String password) async {
    await _run(() async => auth.signUpWithEmail(email, password));
  }

  Future<void> signInWithGoogle() async {
    await _run(() async => auth.signInWithGoogle());
  }

  Future<void> signOut() async {
    await _run(() async => auth.signOut());
  }

  Future<void> _run(Future<void> Function() fn) async {
    _busy = true;
    _error = null;
    notifyListeners();
    try {
      await fn();
    } catch (e) {
      _error = e.toString();
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}

