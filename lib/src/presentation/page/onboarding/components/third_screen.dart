import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/constant.dart';
import '../../../../common/images.dart';
import '../../../../common/strings.dart';
import '../../../custom_widget/custom_text.dart';

class ThirdScreen extends StatelessWidget {
  final ThemeData theme;

  const ThirdScreen({
    super.key,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: SPACE24.w),
                  child: CustomText(
                    name: paracticeyourway,
                    size: SPACE32.sp,
                    fontFamily: PoppinsExtraBold,
                  ),
                ),
              ),
              Container(
                width: SPACE8.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    bottomLeft: Radius.circular(30),
                  ),
                  color: theme.primaryColor,
                ),
              )
            ],
          ),
        ),
        Padding(
          padding:
              EdgeInsets.symmetric(horizontal: SPACE24.w, vertical: SPACE24.h),
          child: RichText(
            text: TextSpan(
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: SPACE18.sp,
                fontFamily: Poppins,
              ),
              children: [
                TextSpan(text: Choose, style: TextStyle(fontFamily: Poppins)),
                TextSpan(
                    text: quickpractice,
                    style: TextStyle(fontFamily: PoppinsBold)),
                TextSpan(text: ortake, style: TextStyle(fontFamily: Poppins)),
                TextSpan(
                    text: fullscal, style: TextStyle(fontFamily: PoppinsBold)),
                TextSpan(
                    text: anytimeasMany, style: TextStyle(fontFamily: Poppins)),
              ],
            ),
          ),
        ),
        SizedBox(height: SPACE8.h),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: SPACE18.w),
            child: Image.asset(
              Images.ONBOARDINGIMAGE4,
              width: double.infinity,
            ),
          ),
        ),
        SizedBox(height: SPACE15.h),
      ],
    );
  }
}
