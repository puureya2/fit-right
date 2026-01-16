import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fyp2/data/repositories/auth_repository.dart';

class AuthController extends ChangeNotifier {
  final AuthRepository _authRepository;

  AuthController({required AuthRepository authRepository}) : _authRepository = authRepository;

  // FIXED: Accessing the public getter from the repository
  User? get currentUser => _authRepository.currentUser;

  // Listen to user changes (useful for updating UI automatically)
  Stream<User?> get userChanges => _authRepository.user;

  Future<void> signInWithEmailAndPassword(String email, String password) async {
    try {
      await _authRepository.signInWithEmailAndPassword(email, password);
      notifyListeners();
    } on FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'An unknown authentication error occurred.');
    } catch (e) {
      throw AuthException('An unexpected error occurred during sign in.');
    }
  }

  Future<void> registerWithEmailAndPassword(String email, String password) async {
    try {
      await _authRepository.registerWithEmailAndPassword(email, password);
      notifyListeners();
    } on FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'An unknown authentication error occurred.');
    } catch (e) {
      throw AuthException('An unexpected error occurred during registration.');
    }
  }

  Future<void> signOut() async {
    try {
      await _authRepository.signOut();
      notifyListeners();
    } catch (e) {
      throw AuthException('An unexpected error occurred during sign out.');
    }
  }
}

class AuthException implements Exception {
  final String message;
  AuthException(this.message);

  @override
  String toString() => 'AuthException: $message';
}
