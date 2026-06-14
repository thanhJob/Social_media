import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:social_media/components/my.drawer.dart';
import 'package:social_media/components/my.list.title.dart';
import 'package:social_media/components/my.post.button.dart';
import 'package:social_media/components/my.textfield.dart';
import 'package:social_media/database/firestore.dart';
import 'package:social_media/services/auth.service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // text controller
  TextEditingController postController = TextEditingController();
  // firestore access
  final FireStoreDatabase database = FireStoreDatabase();

  // function create a new post
  void _addPost() {
    if (postController.text.isNotEmpty) {
      String message = postController.text.trim();
      database.createNewPost(message);
    }

    // clear the text controller
    postController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: Text("W A L L "),
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
      ),
      drawer: MyDrawer(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              children: [
                Expanded(
                  child: MyTextField(
                    hintText: 'Say something...',
                    obscureText: false,
                    controller: postController,
                  ),
                ),
                MyPostButton(onTap: _addPost),
              ],
            ),
          ),
          // posts
          _listPost(),
        ],
      ),
    );
  }

  Widget _listPost() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('posts').snapshots(),
      builder: (ctx, AsyncSnapshot<QuerySnapshot> snapshot) {
        // show a loader
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        // check if collection is empty
        if (snapshot.data == null || snapshot.data!.docs.isEmpty) {
          return Center(child: Text('Users not found'));
        }
        if (snapshot.hasData) {
          // get all data
          final docs = snapshot.data!.docs;
          return Expanded(
            child: ListView.builder(
              itemCount: docs.length,
              itemBuilder: (ctx, index) {
                final postsData = docs[index].data() as Map<String, dynamic>;
                String subtitle = postsData['UserEmail'];
                String message = postsData['PostMessage'];
                return Column(
                  children: [MyListTitle(message: message, subtitle: subtitle)],
                );
              },
            ),
          );
        } else {
          return Center(child: Text("The post not found."));
        }
      },
    );
  }
}
