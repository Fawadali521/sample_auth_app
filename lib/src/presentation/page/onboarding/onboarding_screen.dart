import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingoacademy/injection.dart';
import 'package:lingoacademy/src/common/constant.dart';
import 'package:lingoacademy/src/common/images.dart';
import 'package:lingoacademy/src/presentation/cubit/onboarding/onboarding_cubit.dart';
import 'package:lingoacademy/src/presentation/cubit/onboarding/onboarding_state.dart';
import 'package:lingoacademy/src/presentation/page/onboarding/components/first_screen.dart';
import 'package:lingoacademy/src/presentation/page/onboarding/components/navigation_controller.dart';
import 'package:lingoacademy/src/presentation/page/onboarding/components/second_screen.dart';
import 'package:lingoacademy/src/presentation/page/onboarding/components/third_screen.dart';
import 'package:lingoacademy/src/presentation/page/onboarding/components/welcome_screen.dart';
import 'package:lingoacademy/src/services/local_storage_service.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});
  final localStorage = locator<LocalStorageService>();

  @override
  Widget build(BuildContext context) {
    final onboardingCubit = context.read<OnboardingCubit>();
    final theme = Theme.of(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: theme.scaffoldBackgroundColor,
        statusBarIconBrightness: theme.brightness,
      ),
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        extendBodyBehindAppBar: true,
        extendBody: true,
        body: SafeArea(
          child: BlocBuilder<OnboardingCubit, OnboardingState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  onboardingCubit.currentIndex > 0
                      ? Padding(
                          padding: EdgeInsets.only(
                              left: SPACE24.w,
                              bottom: SPACE32.h,
                              top: SPACE14.h),
                          child: Image.asset(
                            IconsAssets.LOGO,
                            width: 39.w,
                            height: 39.w,
                          ),
                        )
                      : SizedBox(),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: Duration(milliseconds: 700),
                      transitionBuilder:
                          (Widget child, Animation<double> animation) {
                        return FadeTransition(opacity: animation, child: child);
                      },
                      child: IndexedStack(
                        key: ValueKey<int>(onboardingCubit.currentIndex),
                        index: onboardingCubit.currentIndex,
                        children: [
                          WelcomeScreen(theme: theme),
                          FirstScreen(theme: theme),
                          SecondScreen(theme: theme),
                          ThirdScreen(theme: theme),
                        ],
                      ),
                    ),
                  ),
                  NavigationControls(
                    theme: theme,
                    onboardingCubit: onboardingCubit,
                    context: context,
                    localStorage: localStorage,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
