import 'dart:developer' as developer;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// A sentence a person can act on, for anything the auth screens can hit.
///
/// The screens show this string; the exception itself goes to the log through
/// [logAuthError]. Nothing here swallows an error: the caller still logs it, it
/// just stops putting `[cloud_firestore/permission-denied] ...` in front of a
/// user.
String authErrorMessage(Object error) {
  if (error is FirebaseAuthException) {
    switch (error.code) {
      case 'network-request-failed':
        return 'No connection. Check your internet and try again.';
      case 'too-many-requests':
        return 'Too many attempts. Wait a minute and try again.';
      case 'invalid-verification-code':
        return 'That code is not right. Check the message and try again.';
      case 'invalid-verification-id':
      case 'session-expired':
        return 'That code has expired. Send a new one.';
      case 'email-already-in-use':
      case 'credential-already-in-use':
        return 'That email is already registered. Sign in instead.';
      case 'weak-password':
        return 'That password is too short. Use at least six characters.';
      case 'invalid-email':
        return 'That email address does not look right.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'That email and password do not match an account.';
      case 'operation-not-allowed':
        return 'This sign-in method is turned off right now.';
      default:
        return 'Something went wrong signing you in. Try again.';
    }
  }

  if (error is FirebaseException) {
    switch (error.code) {
      case 'permission-denied':
        return 'The app could not reach your account just now. Try again in a moment.';
      case 'unavailable':
        return 'No connection. Check your internet and try again.';
      default:
        return 'Something went wrong. Try again in a moment.';
    }
  }

  // The phone-auth data source throws ready-made sentences as strings.
  if (error is String) {
    final String message = error.trim();
    if (message.isNotEmpty) return message;
  }

  return 'Something went wrong. Try again in a moment.';
}

/// Sends the real error to the log, never to the screen.
void logAuthError(String where, Object error, [StackTrace? stackTrace]) {
  developer.log(
    where,
    name: 'fixit.auth',
    error: error,
    stackTrace: stackTrace,
  );
}
