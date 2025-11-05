import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingoacademy/src/common/colors.dart';
import 'package:lingoacademy/src/common/constant.dart';
import 'package:lingoacademy/src/presentation/custom_widget/custom_switch_button.dart';

class CustomModeWidget extends StatelessWidget {
  const CustomModeWidget({
    super.key,
    required this.isSwitched,
    required this.onChanged,
    required this.title,
    required this.description,
    required this.icon,
  });

  final bool isSwitched;
  final Function(bool) onChanged;
  final String title;
  final String description;
  final String icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: SPACE16.w, vertical: SPACE12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(RADIUS20),
        color: Theme.of(context).dividerColor,
      ),
      child: Row(
        children: [
          Image.asset(
            icon,
            width: SPACE40.w,
          ),
          SizedBox(width: SPACE16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.labelLarge),
                SizedBox(height: 4),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: ColorLight.textBlack,
                      ),
                ),
              ],
            ),
          ),
          SizedBox(width: SPACE12.w),
          CustomSwitchButton(
            value: isSwitched,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
