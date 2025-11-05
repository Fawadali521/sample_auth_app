import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/constant.dart';
import '../../../../common/images.dart';
import '../../../../common/strings.dart';

class SignUpHeader extends StatelessWidget {
  final String? title;
  const SignUpHeader({this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: SPACE24.h),
        Image.asset(
          IconsAssets.LOGO,
          width: LOGOSIZE.w,
          height: LOGOSIZE.w,
        ),
        SizedBox(height: SPACE24.h),
        Text(
          title ?? letscreateacount,
          style: Theme.of(context).textTheme.displayMedium,
          textAlign: TextAlign.center,
        ),
   
      ],
    );
  }
}
