import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthService extends ChangeNotifier {
  // get instance of firebase auth and firestore
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // sign in user
  Future<UserCredential> signIn(String email, password) async {
    try {
      UserCredential userCredential = await _firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.code);
    }
  }

  // log out user
  Future<void> logOut() async {
    try {
      return await _firebaseAuth.signOut();
    } on FirebaseAuthException catch (e) {
      throw Exception(e.code);
    }
  }

  // create a new user
  Future<UserCredential> createUser(String email, password, userName) async {
    try {
      // try to create a new user with email and password
      UserCredential newUser = await _firebaseAuth
          .createUserWithEmailAndPassword(
            email: email.trim(),
            password: password.trim(),
          );

      // add a new document to firestore with the same id as the user id
      User? user = newUser.user;
      if (user != null) {
        await _firestore
            .collection('users')
            .doc(newUser.user?.uid)
            .set({
              'uid': newUser.user?.uid,
              'email': newUser.user?.email,
              'userName': userName,
              'createdAt': FieldValue.serverTimestamp(),
            }, SetOptions(merge: true))
            .then((value) => print("User added to Firestore"))
            .catchError((error) => print("Failed to add user: $error"));
      }
      return newUser;
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
