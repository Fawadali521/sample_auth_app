import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomOutlinedButton extends StatelessWidget {
  const CustomOutlinedButton({
    super.key,
    required this.onTap,
    this.label,
    this.icon,
  });

  final void Function()? onTap;
  final String? label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return OutlinedButton(
      onPressed: onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          icon != null
              ? Align(
                  alignment: Alignment.centerLeft,
                  child: Icon(
                    icon,
                    color: theme.primaryColor,
                    size: 20.w,
                  ),
                )
              : const SizedBox(),
          Text(
            label ?? '',
            style: theme.textTheme.headlineLarge,
          ),
        ],
      ),
    );
  }
}
