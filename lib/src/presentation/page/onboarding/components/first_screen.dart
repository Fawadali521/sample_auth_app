import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/constant.dart';
import '../../../../common/images.dart';
import '../../../../common/strings.dart';
import '../../../custom_widget/custom_text.dart';

class FirstScreen extends StatelessWidget {
  final ThemeData theme;

  const FirstScreen({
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
                    name: WhatLingoAcademy,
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
                fontFamily: Poppins,
                fontSize: SPACE18.sp,
              ),
              children: [
                TextSpan(text: An, style: TextStyle(fontFamily: Poppins)),
                TextSpan(
                  text: AIpowered,
                  style: TextStyle(fontFamily: PoppinsBold),
                ),
                TextSpan(
                    text: thathelps, style: TextStyle(fontFamily: Poppins)),
                TextSpan(
                  text: customized,
                  style: TextStyle(fontFamily: PoppinsBold),
                ),
                TextSpan(text: tests, style: TextStyle(fontFamily: Poppins)),
              ],
            ),
          ),
        ),
        SizedBox(height: SPACE8.h),
        Expanded(
          child: Image.asset(
            Images.ONBOARDINGIMAGE2,
            width: double.infinity,
          ),
        ),
        SizedBox(height: SPACE40.h),
      ],
    );
  }
}
