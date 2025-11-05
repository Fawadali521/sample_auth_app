import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingoacademy/src/common/constant.dart';
import 'package:lingoacademy/src/common/strings.dart';

class CustomParacticeText extends StatelessWidget {
  const CustomParacticeText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: SPACE22.h),
          child: Text(
            Customizeyourpracticesession,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: 18.sp,
                ),
          ),
        ),
        Divider(
          color: Theme.of(context).cardColor,
          thickness: 1,
          height: 0,
        )
      ],
    );
  }
}
