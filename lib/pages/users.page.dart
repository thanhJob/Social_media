import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:social_media/components/my.back.button.dart';
import 'package:social_media/components/my.drawer.dart';

class UsersList extends StatefulWidget {
  const UsersList({super.key});

  @override
  State<UsersList> createState() => _UserListState();
}

class _UserListState extends State<UsersList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _userList());
  }

  Widget _userList() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('users').snapshots(),
      builder: (ctx, AsyncSnapshot<QuerySnapshot> snapshot) {
        // Handle connection errors
        if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        }
        // show a loader
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        // check if collection is empty
        if (snapshot.data == null || snapshot.data!.docs.isEmpty) {
          return Center(child: Text('Users not found'));
        }
        if (snapshot.hasData) {
          final docs = snapshot.data!.docs;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 50, left: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [MyBackButton()],
                ),
              ),
              SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.all(0),
                  itemCount: docs.length,
                  itemBuilder: (ctx, index) {
                    final userData = docs[index].data() as Map<String, dynamic>;
                    return ListTile(
                      title: Text(userData['userName']),
                      subtitle: Text(userData['email']),
                    );
                  },
                ),
              ),
            ],
          );
        } else {
          return Text("No user data found.");
        }
      },
    );
  }
}
