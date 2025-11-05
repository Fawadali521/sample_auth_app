import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingoacademy/src/common/colors.dart';
import 'package:lingoacademy/src/presentation/custom_widget/custom_gradient_divider.dart';
import 'package:lingoacademy/src/utilities/extensions/sizedbox_extension.dart';

import '../../common/constant.dart';
import '../../common/images.dart';
import '../../common/strings.dart';
import 'custom_mode_widget.dart';

class CustomPracticeModesSection extends StatelessWidget {
  const CustomPracticeModesSection({
    super.key,
    required this.isSwitchedTutor,
    required this.onChangedTutorMode,
    required this.isSwitchedTimed,
    required this.onChangedTimedMode,
  });

  final bool isSwitchedTutor;
  final Function(bool) onChangedTutorMode;
  final bool isSwitchedTimed;
  final Function(bool) onChangedTimedMode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    log("isSwitchedTutor: $isSwitchedTutor");
    log("is time: $isSwitchedTimed");
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SPACE16.h.ph,
        Text(
          PracticeModes,
          style: theme.textTheme.headlineLarge,
        ),
        Text(
          PracticeModesDescription,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: ColorLight.textBlack,
          ),
        ),
        SPACE16.h.ph,
        CustomModeWidget(
          isSwitched: isSwitchedTutor,
          icon: IconsAssets.TUTOR,
          title: TutorMode,
          description: TutorModeDescription,
          onChanged: onChangedTutorMode,
        ),
        SPACE8.h.ph,
        CustomModeWidget(
          isSwitched: isSwitchedTimed,
          icon: IconsAssets.TIME,
          title: TimeMode,
          description: TimeModeDescription,
          onChanged: onChangedTimedMode,
        ),
        SPACE30.h.ph,
        CustomGradientDivider(),
      ],
    );
  }
}
