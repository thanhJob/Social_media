import 'package:flutter/material.dart';
import 'package:social_media/pages/login.page.dart';
import 'package:social_media/pages/register.page.dart';

class RegisterOrLogin extends StatefulWidget {
  const RegisterOrLogin({super.key});

  @override
  State<RegisterOrLogin> createState() => _RegisterOrLoginState();
}

class _RegisterOrLoginState extends State<RegisterOrLogin> {
  // initialize show the login screen of the register screen
  bool showLoginScreen = true;

  void toggleScreen() {
    setState(() {
      showLoginScreen = !showLoginScreen;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showLoginScreen) {
      return LoginPage(onTapSignUp: toggleScreen);
    } else {
      return RegisterPage(onTapSignIn: toggleScreen);
    }
  }
}
