import 'package:flutter/material.dart';

class CustomSimpleDivider extends StatelessWidget {
  const CustomSimpleDivider({
    super.key,
    this.color,
  });
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return Divider(
      color: color ?? Theme.of(context).cardColor,
      thickness: 1,
      height: 0,
    );
  }
}
