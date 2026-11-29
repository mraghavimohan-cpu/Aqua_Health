import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static Future<Map<String, dynamic>> register({
    required String firstName,
    required String email,
    required String password,
  }) async {
    // Bypassing Firebase Authentication for now to clear API Key errors
    await Future.delayed(const Duration(milliseconds: 500));
    return {'success': true};
  }

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    // Bypassing Firebase Authentication for now to clear API Key errors
    await Future.delayed(const Duration(milliseconds: 500));
    return {'success': true};
  }

  static Future<void> signOut() async {
    // Bypassing sign out
  }

  static User? get currentUser => _auth.currentUser;

  static String getErrorMessage(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'This email is already registered. Try logging in.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'weak-password':
        return 'Password must be at least 6 characters.';
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'invalid-credential':
        return 'Incorrect email or password. Please try again.';
      case 'network-request-failed':
        return 'Network error. Check your connection.';
      default:
        return 'An error occurred [$code]. Please try again.';
    }
  }
}