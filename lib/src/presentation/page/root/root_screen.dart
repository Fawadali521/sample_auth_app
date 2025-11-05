import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:haptic_feedback/haptic_feedback.dart';
import 'package:lingoacademy/src/common/colors.dart';
import 'package:lingoacademy/src/common/constant.dart';
import 'package:lingoacademy/src/common/images.dart';
import 'package:lingoacademy/src/presentation/page/dashboard/dashboard_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen>
    with SingleTickerProviderStateMixin {
  int selectedIndex = 0;
  List<Widget> screens = [
    const DashBoardScreen(),
    const DashBoardScreen(),
    const DashBoardScreen(),
  ];
  List<String> icons = [
    IconsAssets.HOME,
    IconsAssets.METRICS,
    IconsAssets.SETTINGS,
  ];
  List<String> names = [
    "Home",
    "Metrics",
    "Settings",
  ];
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Theme.of(context).scaffoldBackgroundColor,
        statusBarIconBrightness: Theme.of(context).brightness,
      ),
      child: SafeArea(
        child: Scaffold(
          body: screens[selectedIndex],
          bottomNavigationBar: Container(
            padding: EdgeInsets.symmetric(horizontal: SPACE40.w),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(RADIUS20),
                topRight: Radius.circular(RADIUS20),
              ),
              boxShadow: [
                BoxShadow(
                  color: ColorLight.iconDisable.withValues(alpha: 0.1),
                  blurRadius: 2,
                  offset: Offset(1, -2),
                ),
                BoxShadow(
                  color: ColorLight.iconDisable.withValues(alpha: 0.1),
                  blurRadius: 2,
                  offset: Offset(-1, -2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(3, (index) {
                return GestureDetector(
                  onTap: () async {
                    if (index != selectedIndex) {
                      _animationController.forward(from: 0.0);
                      await Haptics.vibrate(HapticsType.soft);
                      setState(() {
                        selectedIndex = index;
                      });
                    }
                  },
                  child: Padding(
                    padding: EdgeInsets.only(
                        top: SPACE8.h,
                        bottom: SPACE20.h,
                        left: SPACE8.w,
                        right: SPACE8.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedBuilder(
                          animation: _animationController,
                          builder: (context, child) {
                            final scale = selectedIndex == index
                                ? Tween<double>(begin: 0.8, end: 1.0)
                                    .evaluate(CurvedAnimation(
                                    parent: _animationController,
                                    curve: Curves.easeInOut,
                                  ))
                                : 1.0;
                            return Transform.scale(
                              scale: scale,
                              child: Image.asset(
                                icons[index],
                                height: SPACE25,
                                color: selectedIndex == index
                                    ? Theme.of(context).highlightColor
                                    : ColorLight.iconDisable,
                              ),
                            );
                          },
                        ),
                        Text(
                          names[index],
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: selectedIndex == index
                                        ? Theme.of(context).highlightColor
                                        : ColorLight.iconDisable,
                                    fontSize: 8.sp,
                                  ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
