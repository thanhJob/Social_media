import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:social_media/components/my.back.button.dart';
import 'package:social_media/components/my.drawer.dart';
import 'package:social_media/pages/login.page.dart';
import 'package:social_media/services/auth.gate.dart';

class ProfileUserPage extends StatefulWidget {
  const ProfileUserPage({super.key});

  @override
  State<ProfileUserPage> createState() => _ProfileUserPageState();
}

class _ProfileUserPageState extends State<ProfileUserPage> {
  // get current logged in user
  final User? currentUser = FirebaseAuth.instance.currentUser;

  // Future to fetch user detail
  Future<DocumentSnapshot<Map<String, dynamic>>> getCurrentUser() async {
    return await FirebaseFirestore.instance
        .collection("users")
        .doc(currentUser!.email)
        .get();
  }

  // get instance auth firebase
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: buildProfileUser(),
    );
  }

  Widget buildProfileUser() {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        }

        if (snapshot.hasData && snapshot.data != null) {
          User user = snapshot.data!;
          return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
            future: FirebaseFirestore.instance
                .collection('users')
                .doc(user.uid)
                .get(),
            builder: (context, snapshot) {
              // loading...
              if (!snapshot.hasData) {
                return Center(
                  child: CircularProgressIndicator(
                    color: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.color?.withValues(alpha: 0.9),
                  ),
                );
              }
              // not found user
              if (!snapshot.data!.exists) {
                return Center(child: Text('Not found user'));
              }

              var userData = snapshot.data!.data() as Map<String, dynamic>;
              return Center(
                child: Column(
                  children: [
                    // back button
                    Padding(
                      padding: const EdgeInsets.only(top: 50, left: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [MyBackButton()],
                      ),
                    ),
                    SizedBox(height: 25),
                    Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      padding: EdgeInsets.all(20),
                      child: Icon(Icons.person, size: 60),
                    ),
                    SizedBox(height: 10),
                    Text(
                      userData['userName'],
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(userData['email'], style: TextStyle(fontSize: 20)),
                  ],
                ),
              );
            },
          );
        }

        return Center(child: Text('Not found data'));
      },
    );
  }
}
