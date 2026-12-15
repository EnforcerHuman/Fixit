/// Keeps a failed sign-up from leaving a session behind.
///
/// Google sign-up signs in before it can read the account's own record, so from
/// that point on a Firebase session exists. Every way out of that attempt except
/// success has to clear it: a null result means "this account already exists, do
/// not keep it signed in", and a thrown error means the read or the sign-in
/// failed and the session must not outlive the failure.
///
/// A sign-out that itself fails is swallowed on purpose. The caller is already
/// handling a failure, and that failure is what it has to report.
Future<T?> clearSessionsUnless<T>(
  Future<T?> Function() attempt, {
  required Future<void> Function() signOutFirebase,
  required Future<void> Function() signOutGoogle,
}) async {
  try {
    final T? result = await attempt();
    if (result == null) {
      await _quietly(signOutFirebase);
      await _quietly(signOutGoogle);
    }
    return result;
  } catch (_) {
    await _quietly(signOutFirebase);
    await _quietly(signOutGoogle);
    rethrow;
  }
}

Future<void> _quietly(Future<void> Function() signOut) async {
  try {
    await signOut();
  } catch (_) {
    // Never replaces the error the caller is already handling.
  }
}
