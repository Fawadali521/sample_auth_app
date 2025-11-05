import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/constant.dart';
import '../../../../common/images.dart';
import '../../../../common/strings.dart';
import '../../../custom_widget/custom_text.dart';

class WelcomeScreen extends StatelessWidget {
  final ThemeData theme;

  const WelcomeScreen({
    super.key,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 900.h,
      child: Stack(
        children: [
          Image.asset(
            Images.ONBOARDINGIMAGE1,
            width: double.infinity,
            height: 650.h,
            fit: BoxFit.fill,
          ),
          Positioned(
            top: 485.h,
            left: 38.w,
            right: 45.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  IconsAssets.LOGO,
                  width: 62.w,
                  height: 62.w,
                ),
                Padding(
                  padding: EdgeInsets.only(top: SPACE18.h, bottom: SPACE16.h),
                  child: CustomText(
                    name: welcomeLingoAcademy,
                    size: SPACE32.sp,
                    fontFamily: PoppinsExtraBold,
                  ),
                ),
                RichText(
                  text: TextSpan(
                    style: theme.textTheme.bodyLarge
                        ?.copyWith(fontFamily: Poppins),
                    children: [
                      TextSpan(
                          text: yourjourney,
                          style: TextStyle(fontFamily: Poppins)),
                      TextSpan(
                          text: IELTS,
                          style: TextStyle(fontFamily: PoppinsBold)),
                      TextSpan(
                          text: successbegins,
                          style: TextStyle(fontFamily: Poppins)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
