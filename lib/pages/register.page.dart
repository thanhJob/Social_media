import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:social_media/components/awesome.snackbar.dart';
import 'package:social_media/components/my.button.dart';
import 'package:social_media/components/my.textField.check.dart';
import 'package:social_media/components/my.textfield.dart';
import 'package:social_media/helper/helper.function.dart';
import 'package:social_media/services/auth.service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key, required this.onTapSignIn});

  final void Function() onTapSignIn;

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // get list content type for awesome snackbar
  final List<ContentType> contentType = [
    ContentType.success,
    ContentType.warning,
    ContentType.help,
    ContentType.failure,
  ];
  // text editing controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController usernameController = TextEditingController();

  // register method
  void register() async {
    // get auth service instance
    final AuthService authService = AuthService();
    // get data text
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();
    final userName = usernameController.text.trim();

    // check if email and password are not empty
    if (email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty ||
        userName.isEmpty) {
      displayMessagerToUser(context, "Please fill in all fields");

      return;
    }
    // check if password and confirm password are the same
    if (password != confirmPassword) {
      displayMessagerToUser(
        context,
        "Password and confirm password do not match",
      );
      return;
    }

    try {
      final UserCredential user = await authService.createUser(
        email,
        password,
        userName,
      );
      // Handle successful registration (e.g., navigate to home page)
      if (user.user != null) {
        displayMessagerToUser(context, "Registration successful!");
      }
    } catch (e) {
      if (!mounted) return;
      displayMessagerToUser(context, "Registration failed. Please try again.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: 150),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // logo
              Icon(
                Icons.person,
                size: 80,
                color: Theme.of(
                  context,
                ).colorScheme.inversePrimary.withValues(alpha: 0.5),
              ),

              SizedBox(height: 25),
              // app name
              Text(
                'M I N I S O C I A L',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.color?.withValues(alpha: 0.5),
                ),
              ),
              SizedBox(height: 25),
              // user name text field
              MyTextField(
                hintText: 'User Name',
                obscureText: false,
                controller: usernameController,
              ),
              // email text field
              MyTextField(
                hintText: 'Email',
                obscureText: false,
                controller: emailController,
              ),
              SizedBox(height: 10),
              // password text field
              MyTextFieldCheck(
                hintText: 'Password',
                controller: passwordController,
              ),
              SizedBox(height: 10),
              // confirm password text field
              MyTextFieldCheck(
                hintText: 'Confirm Password',
                controller: confirmPasswordController,
              ),
              // sign in button
              SizedBox(height: 20),
              MyButton(text: 'Register', onPressed: register),
              // don't have an account? sign up
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'You already have an account?',
                    style: TextStyle(
                      color: Theme.of(
                        context,
                      ).textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(width: 1),
                  TextButton(
                    onPressed: widget.onTapSignIn,
                    child: Text(
                      'Sign In',
                      style: TextStyle(
                        color: Theme.of(
                          context,
                        ).textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
