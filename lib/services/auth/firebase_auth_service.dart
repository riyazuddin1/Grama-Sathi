import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:google_sign_in/google_sign_in.dart';

import '../../models/app_user.dart';
import 'auth_service.dart';

class FirebaseAuthService implements AuthService {
  FirebaseAuthService({required this.firebaseEnabled});

  final bool firebaseEnabled;

  final _offlineController = StreamController<AppUser?>.broadcast();
  AppUser? _offlineUser;
  GoogleSignIn? _google;

  @override
  Stream<AppUser?> authStateChanges() {
    if (!firebaseEnabled) return _offlineController.stream;
    return fb.FirebaseAuth.instance.authStateChanges().map(_mapUser);
  }

  @override
  Future<AppUser?> currentUser() async {
    if (!firebaseEnabled) return _offlineUser;
    return _mapUser(fb.FirebaseAuth.instance.currentUser);
  }

  @override
  Future<AppUser> signInWithEmail(String email, String password) async {
    if (!firebaseEnabled) {
      _offlineUser = AppUser(id: 'offline-$email', email: email, displayName: email.split('@').first);
      _offlineController.add(_offlineUser);
      return _offlineUser!;
    }
    final cred = await fb.FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = _mapUser(cred.user);
    if (user == null) throw StateError('Login failed.');
    return user;
  }

  @override
  Future<AppUser> signUpWithEmail(String email, String password) async {
    if (!firebaseEnabled) {
      _offlineUser = AppUser(id: 'offline-$email', email: email, displayName: email.split('@').first);
      _offlineController.add(_offlineUser);
      return _offlineUser!;
    }
    final cred = await fb.FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = _mapUser(cred.user);
    if (user == null) throw StateError('Signup failed.');
    return user;
  }

  @override
  Future<AppUser> signInWithGoogle() async {
    if (!firebaseEnabled) {
      _offlineUser = const AppUser(id: 'offline-google', email: 'offline.user@gmail.com', displayName: 'Offline User');
      _offlineController.add(_offlineUser);
      return _offlineUser!;
    }

    _google ??= GoogleSignIn.instance;
    await _google!.initialize();
    final googleUser = await _google!.authenticate();
    final googleAuth = googleUser.authentication;
    final credential = fb.GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    final userCred = await fb.FirebaseAuth.instance.signInWithCredential(credential);
    final user = _mapUser(userCred.user);
    if (user == null) throw StateError('Google sign-in failed.');
    return user;
  }

  @override
  Future<void> signOut() async {
    if (!firebaseEnabled) {
      _offlineUser = null;
      _offlineController.add(null);
      return;
    }
    await Future.wait([
      fb.FirebaseAuth.instance.signOut(),
      () async {
        _google ??= GoogleSignIn.instance;
        await _google!.initialize();
        await _google!.signOut();
      }(),
    ]);
  }

  AppUser? _mapUser(fb.User? user) {
    if (user == null) return null;
    return AppUser(
      id: user.uid,
      email: user.email ?? '',
      displayName: user.displayName,
      photoUrl: user.photoURL,
    );
  }
}

