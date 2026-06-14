import 'package:flutter/material.dart';

class MyListTitle extends StatelessWidget {
  MyListTitle({super.key, required this.message, required this.subtitle});
  String message;
  String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: ListTile(
        title: Text(message),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: Theme.of(
              context,
            ).colorScheme.inversePrimary.withValues(alpha: 0.8),
          ),
        ),
      ),
    );
  }
}
