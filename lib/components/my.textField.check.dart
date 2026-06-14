import 'package:flutter/material.dart';

class MyTextFieldCheck extends StatefulWidget {
  const MyTextFieldCheck({
    super.key,
    required this.hintText,
    required this.controller,
  });

  final TextEditingController controller;
  final String hintText;

  @override
  State<MyTextFieldCheck> createState() => _MyTextFieldCheckState();
}

class _MyTextFieldCheckState extends State<MyTextFieldCheck> {
  bool _obsurceText = true;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      child: TextField(
        controller: widget.controller,
        obscureText: _obsurceText,
        style: TextStyle(
          color: Theme.of(
            context,
          ).textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
        ),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: TextStyle(
            color: Theme.of(
              context,
            ).textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
          ),
          filled: true,
          fillColor: Theme.of(context).colorScheme.secondary,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          suffixIcon: IconButton(
            onPressed: () {
              setState(() {
                _obsurceText = !_obsurceText;
              });
            },
            icon: Icon(
              _obsurceText ? Icons.visibility : Icons.visibility_off,
              color: Theme.of(
                context,
              ).textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
            ),
          ),
        ),
      ),
    );
  }
}
