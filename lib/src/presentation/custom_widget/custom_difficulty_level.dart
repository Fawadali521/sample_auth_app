import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingoacademy/src/utilities/extensions/sizedbox_extension.dart';

import '../../common/colors.dart';
import '../../common/constant.dart';
import '../../common/strings.dart';
import 'dot_widget.dart';

class CustomDifficultyLevel extends StatelessWidget {
  const CustomDifficultyLevel({
    super.key,
    required this.onChangeBeginner,
    required this.onChangeIntermediate,
    required this.onChangeAdvanced,
    required this.sliderValue,
  });
  final double sliderValue;
  final VoidCallback onChangeBeginner;
  final VoidCallback onChangeIntermediate;
  final VoidCallback onChangeAdvanced;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SPACE24.h.ph,
        Text(DifficultyLevel, style: theme.textTheme.headlineLarge),
        SPACE4.h.ph,
        Text(
          DifficultyLevelDescription,
          style: theme.textTheme.bodySmall?.copyWith(
            color: ColorLight.textBlack,
          ),
        ),
        SPACE16.h.ph,
        Container(
          padding:
              EdgeInsets.symmetric(horizontal: SPACE14.w, vertical: SPACE12.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(RADIUS20),
            color: theme.dividerColor,
          ),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: SPACE8.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: onChangeBeginner,
                      child: Text(
                        Beginner,
                        style: sliderValue == 0
                            ? theme.textTheme.headlineSmall
                            : theme.textTheme.headlineSmall?.copyWith(
                                color: ColorLight.textBlack,
                              ),
                      ),
                    ),
                    GestureDetector(
                      onTap: onChangeIntermediate,
                      child: Text(
                        Intermediate,
                        style: sliderValue == 1
                            ? theme.textTheme.headlineSmall
                            : theme.textTheme.headlineSmall?.copyWith(
                                color: ColorLight.textBlack,
                              ),
                      ),
                    ),
                    GestureDetector(
                      onTap: onChangeAdvanced,
                      child: Text(
                        Advanced,
                        style: sliderValue == 2
                            ? theme.textTheme.headlineSmall
                            : theme.textTheme.headlineSmall?.copyWith(
                                color: ColorLight.textBlack,
                              ),
                      ),
                    ),
                  ],
                ),
              ),
              SPACE12.h.ph,
              SizedBox(
                width: double.infinity,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Divider Line
                    Positioned.fill(
                      child: Center(
                        child: Container(
                          height: 4.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: theme.primaryColorDark,
                            borderRadius: BorderRadius.circular(RADIUS20),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.only(right: SPACE32.w, left: SPACE24.w),
                      child: Row(
                        children: [
                          DotWidget(
                            onTap: onChangeBeginner,
                            isActive: sliderValue == 0,
                          ),
                          const Spacer(),
                          DotWidget(
                            onTap: onChangeIntermediate,
                            isActive: sliderValue == 1,
                          ),
                          const Spacer(),
                          DotWidget(
                            onTap: onChangeAdvanced,
                            isActive: sliderValue == 2,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SPACE24.h.ph,
      ],
    );
  }
}
