import 'package:flutter/material.dart';
import 'package:lingoacademy/src/common/colors.dart';

class CustomLoader extends StatelessWidget {
  const CustomLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return const CircularProgressIndicator(
      color: ColorLight.primary,
    );
    // Lottie.asset(
    //   Json.LOGO,
    //   height: 170.h,
    //   width: 170.w,
    // );
  }
}
