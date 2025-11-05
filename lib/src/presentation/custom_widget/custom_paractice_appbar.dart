import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lingoacademy/src/common/colors.dart';
import 'package:lingoacademy/src/common/constant.dart';

AppBar customParacticeAppbar(
    {required BuildContext context, required String title}) {
  return AppBar(
    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
    surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
    automaticallyImplyLeading: false,
    titleSpacing: 0,
    leadingWidth: 68.w,
    centerTitle: false,
    shadowColor: ColorLight.iconDisable.withValues(alpha: 0.2),
    elevation: 2,
    leading: GestureDetector(
      onTap: () {
        context.pop();
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SPACE20.w),
        child: Icon(
          CupertinoIcons.back,
          size: 28.w,
          color: Theme.of(context).highlightColor,
        ),
      ),
    ),
    title: Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
    ),
  );
}
