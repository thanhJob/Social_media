import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:social_media/pages/home.page.dart';
import 'package:social_media/pages/profile.user.page.dart';
import 'package:social_media/pages/users.page.dart';
import 'package:social_media/services/auth.service.dart';

class MyDrawer extends StatefulWidget {
  const MyDrawer({super.key});

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  // logout function
  void logOut() {
    // get auth service instance
    // final _authService = Provider.of<AuthService>(context, listen: false);
    // try {
    //   await _authService.logOut();
    // } catch (e) {
    //   ScaffoldMessenger.of(
    //     context,
    //   ).showSnackBar(SnackBar(content: Text(e.toString())));
    // }
    FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // drawer header
          DrawerHeader(
            child: Icon(
              Icons.person,
              size: 60,
              color: Theme.of(
                context,
              ).textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
            ),
          ),
          // home title
          ListTile(
            leading: Icon(
              Icons.home,
              color: Theme.of(
                context,
              ).textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
            ),
            title: Text("H O M E"),
            onTap: () {
              // Handle home navigation
              Navigator.of(context).push(
                MaterialPageRoute(builder: (ctx) => HomePage()),
              ); // Close the drawer
            },
          ),
          // user profile title
          ListTile(
            leading: Icon(
              Icons.person,
              color: Theme.of(
                context,
              ).textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
            ),
            title: Text("P R O F I L E"),
            onTap: () {
              // Handle profile navigation
              Navigator.of(context).push(
                (MaterialPageRoute(builder: (context) => ProfileUserPage())),
              );
            },
          ),
          ListTile(
            leading: Icon(
              Icons.settings,
              color: Theme.of(
                context,
              ).textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
            ),
            title: Text("S E T T I N G S"),
            onTap: () {
              // Handle settings navigation
            },
          ),
          // users title
          ListTile(
            leading: Icon(
              Icons.people,
              color: Theme.of(
                context,
              ).textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
            ),
            title: Text("U S E R S"),
            onTap: () {
              // Handle users navigation
              Navigator.of(
                context,
              ).push((MaterialPageRoute(builder: (context) => UsersList())));
            },
          ),
          // logout title
          ListTile(
            leading: IconButton(
              icon: Icon(Icons.logout),
              color: Theme.of(
                context,
              ).textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
              onPressed: logOut,
            ),
            title: Text("L O G O U T"),
          ),
        ],
      ),
    );
  }
}
