import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';

class AwesomeSnackbar extends StatelessWidget {
  const AwesomeSnackbar({
    super.key,
    required this.message,
    required this.title,
    required this.contentType,
  });

  final String message;
  final String title;
  final ContentType contentType;

  @override
  Widget build(BuildContext context) {
    return SnackBar(
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      content: AwesomeSnackbarContent(
        title: title,
        message: message,
        contentType: contentType,
      ),
    );
  }
}
