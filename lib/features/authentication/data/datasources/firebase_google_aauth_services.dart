import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixit/features/authentication/data/datasources/session_cleanup.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuth {
  // Future<User?> signUpWithGoogle() async {
  //   try {
  //     final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

  //     if (googleUser == null) return null;

  //     final GoogleSignInAuthentication googleAuth =
  //         await googleUser.authentication;

  //     final credential = GoogleAuthProvider.credential(
  //       accessToken: googleAuth.accessToken,
  //       idToken: googleAuth.idToken,
  //     );

  //     // Check if the user already exists in Firestore
  //     final userDoc = await FirebaseFirestore.instance
  //         .collection('users')
  //         .where('email', isEqualTo: googleUser.email)
  //         .get();

  //     if (userDoc.docs.isNotEmpty) {
  //       // User already exists
  //       print('User already exists');
  //       return null;
  //     }

  //     // If user doesn't exist, proceed with sign up
  //     final UserCredential userCredential =
  //         await FirebaseAuth.instance.signInWithCredential(credential);

  //     final User? user = userCredential.user;

  //     return user;
  //   } catch (e) {
  //     print('Error during Google sign up: $e');
  //     return null;
  //   }
  // }

  // if (user != null) {
  //   // Create new user document in Firestore
  //   await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
  //     'name': user.displayName,
  //     'email': user.email,
  //     'photoUrl': user.photoURL,
  //     'createdAt': FieldValue.serverTimestamp(),
  //   });
  //   print('New user created and stored in Firestore');
  // }

  Future<User?> signUpWithGoogle() async {
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

    // Cancelled at the Google sheet: nothing was signed in, nothing to clear.
    if (googleUser == null) return null;

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    // Sign in first: the record is keyed by the account's uid, so only then is
    // there a uid to read. This used to query `users` by email, which reads
    // other people's accounts and is refused by any correct rules.
    //
    // Every exit but success clears both sessions, including a failure of the
    // read itself: without that, a permission-denied or an offline read would
    // leave the account signed in on a device where the sign-up never completed.
    return clearSessionsUnless<User>(
      () async {
        final UserCredential userCredential =
            await FirebaseAuth.instance.signInWithCredential(credential);

        final User? user = userCredential.user;
        if (user == null) return null;

        final DocumentSnapshot<Map<String, dynamic>> userDoc =
            await FirebaseFirestore.instance
                .collection('users')
                .doc(user.uid)
                .get();

        // Already signed up: returning null has the sessions cleared for us.
        if (userDoc.exists) return null;

        return user;
      },
      signOutFirebase: () => FirebaseAuth.instance.signOut(),
      signOutGoogle: () => GoogleSignIn().signOut(),
    );
  }

  //Login with google

  Future<void> loginWithGoogle() async {
    try {
      // Trigger the Google sign-in flow
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      if (googleUser != null) {
        // Obtain the auth details from the Google sign-in
        final GoogleSignInAuthentication googleAuth =
            await googleUser.authentication;

        // Create a new credential using the Google tokens
        final AuthCredential credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );

        try {
          // Attempt to sign in with the credential
          final UserCredential userCredential =
              await FirebaseAuth.instance.signInWithCredential(credential);

          // Check if the user is new
          if (userCredential.additionalUserInfo?.isNewUser ?? false) {
            // User doesn't exist, show SnackBar

            // Sign out the user since they don't have an account
            await FirebaseAuth.instance.signOut();
            await GoogleSignIn().signOut();
          } else {
            // User exists, do something like navigate to next page

            // You can add navigation logic here
          }
        } on FirebaseAuthException {
          //
        }
      } else {}
    } catch (e) {
      //handle exception
    }
  }
}
