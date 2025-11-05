import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingoacademy/src/common/constant.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    this.onTap,
    super.key,
    this.label,
    this.color,
    this.minimumSize,
    this.child,
  });
  final VoidCallback? onTap;
  final Color? color;
  final Size? minimumSize;
  final Widget? child;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? theme.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(RADIUS30),
        ),
        minimumSize: minimumSize ?? Size(1.sw, 50.h),
      ),
      child: (label == '' || label == null)
          ? child
          : Text(
              label ?? '',
              style: theme.textTheme.titleLarge,
            ),
    );
  }
}
