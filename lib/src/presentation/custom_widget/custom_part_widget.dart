import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingoacademy/src/common/colors.dart';
import 'package:lingoacademy/src/common/constant.dart';

class CustomPartWidget extends StatelessWidget {
  const CustomPartWidget(
      {super.key,
      required this.isActive,
      this.title,
      required this.description,
      required this.onTap,
      this.margin});

  final bool isActive;
  final String? title;
  final String description;
  final VoidCallback onTap;
  final EdgeInsetsGeometry? margin;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: margin,
        padding:
            EdgeInsets.symmetric(horizontal: SPACE20.w, vertical: SPACE12.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(RADIUS20),
          color: isActive
              ? Theme.of(context).scaffoldBackgroundColor
              : Theme.of(context).dividerColor,
          border: Border.all(
            color: isActive
                ? Theme.of(context).highlightColor
                : Theme.of(context).dividerColor,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  title == null
                      ? SizedBox()
                      : Text(
                          title ?? "",
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                  title == null ? SizedBox() : SizedBox(height: 4),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: ColorLight.textBlack,
                        ),
                  ),
                ],
              ),
            ),
            SizedBox(width: SPACE12.w),
            Icon(
              isActive ? Icons.check_circle : Icons.circle_outlined,
              color: isActive
                  ? Theme.of(context).primaryColor
                  : ColorLight.textBlack,
              size: ICONSIZE24.w,
            ),
          ],
        ),
      ),
    );
  }
}
