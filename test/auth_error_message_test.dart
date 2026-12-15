import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixit/features/authentication/domain/usecase/auth_error_message.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('authErrorMessage', () {
    test('says what to do about a missing connection', () {
      expect(
        authErrorMessage(FirebaseAuthException(
          code: 'network-request-failed',
          message: 'A network error has occurred.',
        )),
        'No connection. Check your internet and try again.',
      );
    });

    test('turns a wrong OTP into a sentence about the code', () {
      expect(
        authErrorMessage(FirebaseAuthException(
          code: 'invalid-verification-code',
          message: 'The SMS code has expired.',
        )),
        'That code is not right. Check the message and try again.',
      );
    });

    test('turns a bad password into a sentence about the pair', () {
      expect(
        authErrorMessage(FirebaseAuthException(
          code: 'invalid-credential',
          message: 'Supplied auth credential is incorrect.',
        )),
        'That email and password do not match an account.',
      );
    });

    test('a refused Firestore read is a moment to try again, not a stack', () {
      expect(
        authErrorMessage(FirebaseException(
          plugin: 'cloud_firestore',
          code: 'permission-denied',
          message: 'Missing or insufficient permissions.',
        )),
        'The app could not reach your account just now. Try again in a moment.',
      );
    });

    test('passes through the sentence the phone-auth source already built', () {
      expect(
        authErrorMessage('An unexpected error occurred. Please try again.'),
        'An unexpected error occurred. Please try again.',
      );
    });

    test('an empty message is not shown as a blank line', () {
      expect(authErrorMessage(''), 'Something went wrong. Try again in a moment.');
    });

    test('an unknown failure still says something a person can act on', () {
      expect(
        authErrorMessage(Exception('PlatformException(...)')),
        'Something went wrong. Try again in a moment.',
      );
      expect(
        authErrorMessage(FirebaseAuthException(code: 'something-new')),
        'Something went wrong signing you in. Try again.',
      );
    });

    test('nothing it returns looks like an exception or a plugin code', () {
      final List<Object> failures = <Object>[
        FirebaseAuthException(code: 'invalid-verification-code', message: 'x'),
        FirebaseException(
          plugin: 'cloud_firestore',
          code: 'permission-denied',
          message: 'Missing or insufficient permissions.',
        ),
        Exception('boom'),
        StateError('boom'),
      ];

      for (final Object failure in failures) {
        final String message = authErrorMessage(failure);
        expect(message, isNot(contains('Exception')));
        expect(message, isNot(contains('cloud_firestore')));
        expect(message, isNot(contains('permission-denied')));
        expect(message.trim(), isNotEmpty);
      }
    });
  });
}
