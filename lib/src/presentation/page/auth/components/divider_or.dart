import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/constant.dart';
import '../../../../common/strings.dart';

class DividerOr extends StatelessWidget {
  const DividerOr({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: <Widget>[
        Expanded(
          child: Container(
            width: double.infinity,
            height: 2.h,
            color: theme.primaryColorDark,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: SPACE20.w),
          child: Text(
            Or,
            style: theme.textTheme.labelLarge,
          ),
        ),
        Expanded(
          child: Container(
            width: double.infinity,
            height: 2.h,
            color: theme.primaryColorDark,
          ),
        ),
      ],
    );
  }
}
