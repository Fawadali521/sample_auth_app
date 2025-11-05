import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingoacademy/src/common/constant.dart';
import 'package:lingoacademy/src/common/strings.dart';
import 'package:lingoacademy/src/presentation/custom_widget/custom_text.dart';

import '../../../../common/images.dart';

class SignUpOnboarding extends StatelessWidget {
  const SignUpOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 311.h,
            width: 364.w,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Images.ONBOARDINGIMAGE5),
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              child: Image.asset(
                IconsAssets.LOGO,
                width: 81.w,
                height: 80.w,
              ),
            ),
          ),
          SizedBox(height: 35.h),
          SizedBox(
            width: 310.w,
            child: CustomText(
              name: 'Let your IELTS journey begin.',
              size: SPACE32,
              fontFamily: PoppinsBold,
              alignment: TextAlign.center,
            ),
          ),
          SizedBox(height: 57.h),
        ],
      ),
    );
  }
}
