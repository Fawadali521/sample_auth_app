// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:haptic_feedback/haptic_feedback.dart';
import 'package:lingoacademy/src/common/constant.dart';
import 'package:lingoacademy/src/common/enum.dart';
import 'package:lingoacademy/src/common/images.dart';
import 'package:lingoacademy/src/common/routes.dart';
import 'package:lingoacademy/src/common/strings.dart';
import 'package:lingoacademy/src/common/toast.dart';
import 'package:lingoacademy/src/presentation/bloc/sign_in_form/sign_in_form_bloc.dart';
import 'package:lingoacademy/src/presentation/custom_widget/custom_elevated_button.dart';
import 'package:lingoacademy/src/presentation/custom_widget/custom_switch_button.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isSwitched = false;
  bool isSwitchedFree = true;
  List<Map<String, String>> items = [
    {
      "title": "Unlimited Practice Sessions",
      "subtitle":
          "Fresh, non-repetitive exercises tailored to your level, every time."
    },
    {
      "title": "Full-Length Mock Exams",
      "subtitle": "Simulate real test conditions to a full-scale exam."
    },
    {
      "title": "Performance Analytics",
      "subtitle": "Track your progress with AI-driven insights and feedback."
    },
    {
      "title": "Tailored Guidance",
      "subtitle": "Personalized, real-time learning guidance."
    },
  ];
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignInFormBloc, SignInFormState>(
      listener: (context, state) {
        if (state.state == RequestState.loaded) {}
        if (state.state == RequestState.error) {
          showToast(
              msg: state.message,
              backgroundColor: Colors.red,
              textColor: Colors.white);
        }
      },
      builder: (context, state) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: Theme.of(context).scaffoldBackgroundColor,
            statusBarIconBrightness: Theme.of(context).brightness,
          ),
          child: SafeArea(
            child: Scaffold(
              resizeToAvoidBottomInset: false,
              body: Padding(
                padding: EdgeInsets.symmetric(horizontal: SCREENPADDING18.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(context),
                      Column(
                        children: items.map((item) {
                          return CustomListTile(
                            title: item["title"]!,
                            subtitle: item["subtitle"]!,
                          );
                        }).toList(),
                      ),
                      SizedBox(height: SPACE14.h),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: SPACE20.w, vertical: SPACE12.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(RADIUS20),
                          color: isSwitched
                              ? Theme.of(context).dividerColor
                              : Theme.of(context).scaffoldBackgroundColor,
                          border: Border.all(
                            color: isSwitched
                                ? Theme.of(context).dividerColor
                                : Theme.of(context).highlightColor,
                            width: 2,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Monthly Plan",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                            fontFamily: PoppinsExtraBold),
                                  ),
                                  SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Text(
                                        "\$5.99",
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                              fontFamily: PoppinsBold,
                                              decoration:
                                                  TextDecoration.lineThrough,
                                              decorationColor: Theme.of(context)
                                                  .highlightColor,
                                            ),
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        "\$2.99",
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineLarge
                                            ?.copyWith(
                                              fontFamily: PoppinsBold,
                                            ),
                                      ),
                                      Text(
                                        "/month",
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                              fontFamily: PoppinsBold,
                                            ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    "No commitments. Cancel Anytime",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          fontSize: 12.sp,
                                          fontFamily: Poppins,
                                        ),
                                  ),
                                ],
                              ),
                            ),

                            CustomSwitchButton(
                              value: isSwitched,
                              onChanged: (value) async {
                                await Haptics.vibrate(HapticsType.soft);
                                setState(() {
                                  isSwitched = value;
                                  isSwitchedFree = !value;
                                });
                              },
                            ),
                            // Switch(
                            //   value: isSwitched,
                            //   onChanged: (value) {
                            //     setState(() {
                            //       isSwitched = value;
                            //     });
                            //   },
                            //   activeColor:
                            //       Theme.of(context).scaffoldBackgroundColor,
                            //   activeTrackColor: Theme.of(context).primaryColor,
                            //   inactiveThumbColor:
                            //       Theme.of(context).scaffoldBackgroundColor,
                            //   inactiveTrackColor:
                            //       Theme.of(context).dividerColor,
                            // ),
                          ],
                        ),
                      ),
                      SizedBox(height: SPACE12.h),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: SPACE20.w, vertical: SPACE12.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(RADIUS20),
                          color: isSwitchedFree
                              ? Theme.of(context).dividerColor
                              : Theme.of(context).scaffoldBackgroundColor,
                          border: Border.all(
                            color: isSwitchedFree
                                ? Theme.of(context).dividerColor
                                : Theme.of(context).highlightColor,
                            width: 2,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "3-Day Free Trial",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                          fontFamily: PoppinsExtraBold,
                                        ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    "Full access to features",
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(
                                          fontFamily: PoppinsBold,
                                          decoration:
                                              TextDecoration.lineThrough,
                                          decorationColor:
                                              Theme.of(context).highlightColor,
                                        ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    "Limited practice features without full-length mock exams.",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          fontFamily: Poppins,
                                          fontSize: 12.sp,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            CustomSwitchButton(
                              value: isSwitchedFree,
                              onChanged: (value) async {
                                await Haptics.vibrate(HapticsType.soft);
                                setState(() {
                                  isSwitchedFree = value;
                                  isSwitched = !value;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: SPACE18.h),
                      CustomElevatedButton(
                        onTap: () async {
                          await Haptics.vibrate(HapticsType.success);
                          context.replace(AppRoutes.ROOT_ROUTE_PATH);
                          // if (_formKey.currentState!.validate()) {
                          //   context
                          //       .read<SignInFormBloc>()
                          //       .add(const SignInFormEvent.signInWithEmail());
                          // }
                        },
                        label: Continue,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: SPACE40.h),
        Image.asset(
          IconsAssets.LOGO,
          width: LOGOSIZE.w,
          height: LOGOSIZE.w,
        ),
        SizedBox(height: SPACE20.h),
        Text(
          PREMIUM,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontFamily: PoppinsBold,
              ),
        ),
        SizedBox(height: SPACE4.h),
        Text(
          unlockappssubscriotion,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontFamily: PoppinsExtraBold,
              ),
        ),
        SizedBox(height: SPACE20.h),
      ],
    );
  }
}

class CustomListTile extends StatelessWidget {
  final String title;
  final String subtitle;
  const CustomListTile({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.check_circle,
          color: Theme.of(context).primaryColor,
          size: ICONSIZE24.w,
        ),
        SizedBox(width: SPACE12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontFamily: PoppinsBold,
                    ),
              ),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontFamily: Poppins,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
