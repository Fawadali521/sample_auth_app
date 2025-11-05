import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lingoacademy/src/common/colors.dart';
import 'package:lingoacademy/src/common/constant.dart';

ThemeData themeLight(BuildContext context) {
  return ThemeData(
    brightness: Brightness.dark,
    cardColor: ColorLight.card,
    disabledColor: ColorLight.disabledButton,
    highlightColor: ColorLight.fontTitle,
    hintColor: ColorLight.fontSubtitle,
    primaryColorDark: ColorLight.fontDisable,
    dividerColor: ColorLight.filled,
    iconTheme: const IconThemeData(
      color: ColorLight.primary,
    ),
    primaryColor: ColorLight.primary,
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: ColorLight.primary,
    ),
    checkboxTheme: const CheckboxThemeData(
      side: BorderSide(
        color: ColorLight.disabledButton,
      ),
    ),
    scaffoldBackgroundColor: ColorLight.background,
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(RADIUS30),
        ),
        side: BorderSide(color: ColorLight.disabledButton),
        minimumSize: Size(1.sw, 50.h),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
      ),
    ),
    textTheme: GoogleFonts.poppinsTextTheme().copyWith(
      displayLarge: GoogleFonts.poppins(
        color: ColorLight.fontTitle,
        fontSize: 32.sp,
        fontWeight: FontWeight.w800,
      ),
      displayMedium: GoogleFonts.poppins(
        color: ColorLight.fontTitle,
        fontSize: 28.sp,
        fontWeight: FontWeight.w800,
      ),
      displaySmall: GoogleFonts.poppins(
        color: ColorLight.fontTitle,
        fontSize: 18.sp,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: GoogleFonts.poppins(
        color: ColorLight.fontTitle,
        fontSize: 14.sp,
        fontWeight: FontWeight.w700,
      ),
      headlineLarge: GoogleFonts.poppins(
        color: ColorLight.primary,
        fontSize: 18.sp,
        fontWeight: FontWeight.w700,
      ),
      headlineMedium: GoogleFonts.poppins(
        color: ColorLight.primary,
        fontSize: 16.sp,
        fontWeight: FontWeight.w700,
      ),
      headlineSmall: GoogleFonts.poppins(
        color: ColorLight.primary,
        fontSize: 14.sp,
        fontWeight: FontWeight.w700,
      ),
      titleLarge: GoogleFonts.poppins(
        color: ColorLight.background,
        fontSize: 20.sp,
        fontWeight: FontWeight.w800,
      ),
      titleSmall: GoogleFonts.poppins(
        color: ColorLight.background,
        fontSize: 14.sp,
        fontWeight: FontWeight.w700,
      ),
      bodyLarge: GoogleFonts.poppins(
        color: ColorLight.fontTitle,
        fontSize: 18.sp,
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: GoogleFonts.poppins(
        color: ColorLight.fontTitle,
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
      ),
      bodySmall: GoogleFonts.poppins(
        color: ColorLight.fontSubtitle,
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
      ),
      labelLarge: GoogleFonts.poppins(
        color: ColorLight.fontTitle,
        fontSize: 16.sp,
        fontWeight: FontWeight.w700,
      ),
      labelMedium: GoogleFonts.poppins(
        color: ColorLight.fontDisable,
        fontSize: 16.sp,
        fontWeight: FontWeight.w700,
      ),
      labelSmall: GoogleFonts.poppins(
        color: ColorLight.primary,
        fontSize: 12.sp,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

// ThemeData themeDark(BuildContext context) {
//   return ThemeData(
//     brightness: Brightness.dark,
//     cardColor: ColorDark.card,
//     disabledColor: ColorDark.disabledButton,
//     hintColor: ColorDark.fontSubtitle,
//     indicatorColor: ColorLight.primary,
//     iconTheme: const IconThemeData(
//       color: ColorDark.fontTitle,
//     ),
//     primaryColor: ColorLight.primary,
//     textSelectionTheme: const TextSelectionThemeData(
//       cursorColor: ColorLight.primary,
//     ),
//     checkboxTheme: const CheckboxThemeData(
//       side: BorderSide(
//         color: ColorLight.disabledButton,
//       ),
//     ),
//     scaffoldBackgroundColor: ColorDark.background,
//     appBarTheme: const AppBarTheme(
//       elevation: 0,
//       centerTitle: true,
//     ),
//     textTheme: GoogleFonts.poppinsTextTheme().copyWith(
//       displayLarge: GoogleFonts.poppins(
//         color: ColorDark.fontTitle,
//         fontSize: 20,
//         fontWeight: FontWeight.w500,
//       ),
//       displayMedium: GoogleFonts.poppins(
//         color: ColorDark.fontTitle,
//         fontSize: 18,
//         fontWeight: FontWeight.w500,
//       ),
//       displaySmall: GoogleFonts.poppins(
//         color: ColorDark.fontTitle,
//         fontSize: 16,
//         fontWeight: FontWeight.w500,
//       ),
//       headlineMedium: GoogleFonts.poppins(
//         color: ColorDark.fontTitle,
//         fontSize: 14,
//         fontWeight: FontWeight.w500,
//       ),
//       headlineSmall: GoogleFonts.poppins(
//         color: ColorDark.fontTitle,
//         fontSize: 12,
//         fontWeight: FontWeight.w500,
//       ),
//       bodyLarge: GoogleFonts.poppins(
//         color: ColorDark.fontTitle,
//         fontSize: 16,
//         fontWeight: FontWeight.normal,
//       ),
//       bodyMedium: GoogleFonts.poppins(
//         color: ColorDark.fontTitle,
//         fontSize: 14,
//         fontWeight: FontWeight.normal,
//       ),
//       titleMedium: GoogleFonts.poppins(
//         color: ColorDark.fontSubtitle,
//         fontSize: 14,
//         fontWeight: FontWeight.normal,
//       ),
//       titleSmall: GoogleFonts.poppins(
//         color: ColorDark.fontSubtitle,
//         fontSize: 12,
//         fontWeight: FontWeight.normal,
//       ),
//       labelLarge: GoogleFonts.poppins(
//         color: Colors.white,
//         fontSize: 14,
//         fontWeight: FontWeight.normal,
//       ),
//     ),
//   );
// }
