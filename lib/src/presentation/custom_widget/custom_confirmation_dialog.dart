import 'package:flutter/material.dart';

class CustomConfirmationDialog extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback? onCancel;
  final VoidCallback onConfirm;

  const CustomConfirmationDialog({
    super.key,
    required this.title,
    required this.description,
    this.onCancel,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Theme.of(context).cardColor,
      title: Text(title, style: Theme.of(context).textTheme.headlineLarge),
      content: Text(description, style: Theme.of(context).textTheme.bodyMedium),
      actions: [
        ElevatedButton(
          onPressed: onCancel ?? () => Navigator.of(context).pop(),
          child: Text(
            "Cancel",
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        ElevatedButton(
          onPressed: onConfirm,
          child: Text(
            "OK",
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
      ],
    );
  }
}
