import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingoacademy/src/common/colors.dart';
import 'package:lingoacademy/src/common/constant.dart';

class DotWidget extends StatelessWidget {
  final bool isActive;
  final VoidCallback onTap;
  const DotWidget({super.key, required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // duration: const Duration(milliseconds: 200),
        width: isActive ? SPACE32.w : SPACE10.w,
        height: isActive ? SPACE32.w : SPACE10.w,
        margin: isActive ? null : EdgeInsets.all(SPACE10.w),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isActive
                ? Theme.of(context).scaffoldBackgroundColor
                : Theme.of(context).primaryColorDark,
            width: 2,
          ),
          gradient: LinearGradient(colors: [
            isActive ? ColorLight.blue : Theme.of(context).primaryColorDark,
            isActive ? ColorLight.primary : Theme.of(context).primaryColorDark,
          ]),
        ),
      ),
    );
  }
}
