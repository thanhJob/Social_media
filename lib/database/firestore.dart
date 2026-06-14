import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FireStoreDatabase {
  // current logged user
  User? user = FirebaseAuth.instance.currentUser;
  // get collection of post firestore
  final CollectionReference posts = FirebaseFirestore.instance.collection(
    'posts',
  );

  // Post a message
  Future<void> createNewPost(String message) {
    return posts.add({
      'UserEmail': user!.email,
      'PostMessage': message,
      'Timestamp': Timestamp.now(),
    });
  }

  // read post from datatbase
  Stream<QuerySnapshot> getPostsStream() {
    final postsStream = FirebaseFirestore.instance
        .collection('posts')
        .orderBy('Timestamp', descending: true)
        .snapshots();
    return postsStream;
  }
}
