import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:social_media/components/my.button.dart';
import 'package:social_media/components/my.textField.check.dart';
import 'package:social_media/components/my.textfield.dart';
import 'package:social_media/services/auth.service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.onTapSignUp});
  final void Function() onTapSignUp;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // text editing controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // sign in method
  void signIn() async {
    // get data text
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    // instance auth service
    final authService = Provider.of<AuthService>(context, listen: false);
    // check if email and password are not empty
    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Please fill in all fields")));
      return;
    }

    try {
      await authService.signIn(email, password);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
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

            // forgot password
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: Theme.of(
                          context,
                        ).textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // sign in button
            SizedBox(height: 15),
            MyButton(text: 'Sign In', onPressed: signIn),
            // don't have an account? sign up
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Don\'t have an account?',
                  style: TextStyle(
                    color: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
                    fontSize: 16,
                  ),
                ),
                SizedBox(width: 1),
                TextButton(
                  onPressed: widget.onTapSignUp,
                  child: Text(
                    'Sign Up',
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
    );
  }
}
