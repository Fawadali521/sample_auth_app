import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:haptic_feedback/haptic_feedback.dart';

import '../../../../common/constant.dart';
import '../../../../common/routes.dart';
import '../../../../services/local_storage_service.dart';
import '../../../cubit/onboarding/onboarding_cubit.dart';
import '../../../custom_widget/custom_elevated_button.dart';

class NavigationControls extends StatelessWidget {
  final ThemeData theme;
  final OnboardingCubit onboardingCubit;
  final BuildContext context;
  final LocalStorageService localStorage;

  const NavigationControls({
    super.key,
    required this.theme,
    required this.onboardingCubit,
    required this.context,
    required this.localStorage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// Indicator
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            4,
            (index) => Container(
              margin: EdgeInsets.symmetric(horizontal: 2.w),
              width: onboardingCubit.currentIndex == index ? 30.w : 10.w,
              height: 10.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: onboardingCubit.currentIndex == index
                    ? theme.primaryColor
                    : theme.primaryColorDark,
              ),
            ),
          ),
        ),

        /// Button
        Padding(
          padding:
              EdgeInsets.symmetric(horizontal: SPACE24.w, vertical: SPACE20.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              onboardingCubit.currentIndex > 1
                  ? GestureDetector(
                      onTap: onboardingCubit.backPage,
                      child: Container(
                        height: 50.h,
                        width: 50.h,
                        margin: EdgeInsets.only(right: SPACE10),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: theme.disabledColor,
                          ),
                        ),
                        child: Icon(
                          Icons.arrow_back_ios_outlined,
                          size: 18.w,
                          color: theme.highlightColor,
                        ),
                      ),
                    )
                  : const SizedBox(),
              Expanded(
                child: CustomElevatedButton(
                  onTap: () async {
                    if (onboardingCubit.currentIndex == 0) {
                      onboardingCubit.nextpage();
                    } else if (onboardingCubit.currentIndex == 3) {
                      await Haptics.vibrate(HapticsType.success);
                      localStorage.ONBOARDING = "onboarding";
                      // ignore: use_build_context_synchronously
                      GoRouter.of(context).replace(AppRoutes.SIGNUP_ROUTE_PATH);
                    }
                  },
                  label:
                      onboardingCubit.currentIndex > 0 ? "Get Started" : "Next",
                  color: theme.highlightColor,
                ),
              ), // Placeholder for alignment
              onboardingCubit.currentIndex < 3 &&
                      onboardingCubit.currentIndex != 0
                  ? GestureDetector(
                      onTap: onboardingCubit.nextpage,
                      child: Container(
                        height: 50.h,
                        width: 50.h,
                        margin: EdgeInsets.only(left: SPACE10.w),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: theme.disabledColor,
                          ),
                        ),
                        child: Icon(
                          Icons.arrow_forward_ios_outlined,
                          size: 18.w,
                          color: theme.highlightColor,
                        ),
                      ),
                    )
                  : const SizedBox(),
            ],
          ),
        ),
      ],
    );
  }
}
