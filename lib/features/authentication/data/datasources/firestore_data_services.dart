import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreDataServices {
  //

  // Future<Map<String, dynamic>?> getUserDetailsById(String userId) async {
  //   try {
  //     print("Fetching user details for userId: $userId");

  //     CollectionReference users =
  //         FirebaseFirestore.instance.collection('users');

  //     print("Querying users collection...");
  //     QuerySnapshot querySnapshot =
  //         await users.where('userId', isEqualTo: userId).limit(1).get();

  //     print("Query complete. Documents found: ${querySnapshot.docs.length}");

  //     if (querySnapshot.docs.isNotEmpty) {
  //       var userData = querySnapshot.docs.first.data() as Map<String, dynamic>;
  //       print("User data found: $userData");
  //       return userData;
  //     } else {
  //       print("No user found with userId: $userId");
  //       return null;
  //     }
  //   } catch (e) {
  //     print("Error fetching user details: $e");
  //     return null;
  //   }
  // }
  /// Reads one user's own record.
  ///
  /// The `users` documents are keyed by the auth uid, so this is a direct read
  /// of that single document. It used to be a query over the whole collection
  /// (`where('id', isEqualTo: userId)`), which asks Firestore for other people's
  /// accounts and is refused by any rules that keep a user to their own record.
  Future<Map<String, dynamic>?> getUserDetailsById(String userId) async {
    final DocumentSnapshot<Map<String, dynamic>> userDoc =
        await FirebaseFirestore.instance.collection('users').doc(userId).get();
    return userDoc.data();
  }
}
