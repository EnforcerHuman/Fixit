import 'package:fixit/features/authentication/data/datasources/session_cleanup.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a successful attempt keeps the session and signs nothing out',
      () async {
    int firebaseOuts = 0;
    int googleOuts = 0;

    final String? result = await clearSessionsUnless<String>(
      () async => 'user-1',
      signOutFirebase: () async => firebaseOuts++,
      signOutGoogle: () async => googleOuts++,
    );

    expect(result, 'user-1');
    expect(firebaseOuts, 0);
    expect(googleOuts, 0);
  });

  test('a null result clears both sessions', () async {
    int firebaseOuts = 0;
    int googleOuts = 0;

    final String? result = await clearSessionsUnless<String>(
      () async => null,
      signOutFirebase: () async => firebaseOuts++,
      signOutGoogle: () async => googleOuts++,
    );

    expect(result, isNull);
    expect(firebaseOuts, 1);
    expect(googleOuts, 1);
  });

  test('a failure clears both sessions and rethrows the original error',
      () async {
    int firebaseOuts = 0;
    int googleOuts = 0;

    await expectLater(
      clearSessionsUnless<String>(
        () async => throw StateError('permission-denied on the users read'),
        signOutFirebase: () async => firebaseOuts++,
        signOutGoogle: () async => googleOuts++,
      ),
      throwsA(isA<StateError>().having(
        (StateError e) => e.message,
        'message',
        'permission-denied on the users read',
      )),
    );

    expect(firebaseOuts, 1);
    expect(googleOuts, 1);
  });

  test('a sign-out that fails does not replace the original error', () async {
    await expectLater(
      clearSessionsUnless<String>(
        () async => throw StateError('the read failed'),
        signOutFirebase: () async => throw StateError('sign-out failed'),
        signOutGoogle: () async => throw StateError('google sign-out failed'),
      ),
      throwsA(isA<StateError>().having(
        (StateError e) => e.message,
        'message',
        'the read failed',
      )),
    );
  });

  test('a failing firebase sign-out does not stop the google sign-out',
      () async {
    int googleOuts = 0;

    await expectLater(
      clearSessionsUnless<String>(
        () async => throw StateError('the read failed'),
        signOutFirebase: () async => throw StateError('sign-out failed'),
        signOutGoogle: () async => googleOuts++,
      ),
      throwsA(isA<StateError>()),
    );

    expect(googleOuts, 1);
  });
}
