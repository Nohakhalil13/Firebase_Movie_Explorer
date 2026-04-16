import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';


// 1. Auth States

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}


// 2. Auth Cubit

class AuthCubit extends Cubit<AuthState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  AuthCubit() : super(AuthInitial());

  // --- LOGIN FUNCTION ---
  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', 'firebase_logged_in');

      emit(AuthSuccess());
    } on FirebaseAuthException catch (e) {
      emit(AuthError(_mapFirebaseError(e.code)));
    } catch (e) {
      emit(AuthError("An unexpected error occurred. Please try again."));
    }
  }

  // --- REGISTER FUNCTION ---
  Future<void> register(String email, String password) async {
    emit(AuthLoading());
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', 'firebase_logged_in');

      emit(AuthSuccess());
    } on FirebaseAuthException catch (e) {
      emit(AuthError(_mapFirebaseError(e.code)));
    } catch (e) {
      emit(AuthError("An unexpected error occurred. Please try again."));
    }
  }

  // --- LOGOUT FUNCTION ---
  Future<void> logout() async {
    await _auth.signOut();
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    
    emit(AuthInitial());
  }

  // --- HELPER: Handle Firebase Errors gracefully ---
  String _mapFirebaseError(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No user found for that email.';
      case 'wrong-password':
        return 'Wrong password provided.';
      case 'invalid-credential':
        return 'Invalid email or password.';
      case 'email-already-in-use':
        return 'An account already exists for this email.';
      case 'invalid-email':
        return 'This email address is not valid.';
      case 'weak-password':
        return 'The password is too weak. (Min 6 characters)';
      default:
        return 'Authentication failed. Please try again.';
    }
  }
}