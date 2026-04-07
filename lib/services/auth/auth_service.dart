import '../../models/app_user.dart';

abstract class AuthService {
  Stream<AppUser?> authStateChanges();

  Future<AppUser?> currentUser();

  Future<AppUser> signInWithEmail(String email, String password);

  Future<AppUser> signUpWithEmail(String email, String password);

  Future<AppUser> signInWithGoogle();

  Future<void> signOut();
}

