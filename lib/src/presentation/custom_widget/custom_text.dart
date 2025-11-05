import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lingoacademy/src/common/constant.dart';
import 'package:lingoacademy/src/common/strings.dart';

// ignore: must_be_immutable
class CustomText extends StatelessWidget {
  CustomText({
    required this.name,
    this.overflow,
    this.maxLines,
    this.size,
    this.weightFont,
    this.alignment,
    this.fontStyle,
    this.height,
    this.color,
    this.fontFamily,
    this.textDecoration,
    this.textDecorationColor,
    super.key,
  });

  final String name;
  double? size;
  FontWeight? weightFont;
  TextAlign? alignment;
  double? height;
  FontStyle? fontStyle;
  Color? color;
  int? maxLines;
  TextOverflow? overflow;
  String? fontFamily;
  TextDecoration? textDecoration;
  Color? textDecorationColor;

  @override
  Widget build(BuildContext context) {
    return Text(name,
        textAlign: alignment,
        maxLines: maxLines,
        overflow: overflow,
        style: TextStyle(
          fontSize: size ?? SPACE16.sp,
          height: height,
          fontStyle: fontStyle,
          color: color,
          decoration: textDecoration ?? TextDecoration.none,
          decorationColor: textDecorationColor ?? Colors.transparent,
          fontWeight: weightFont,
          fontFamily: fontFamily ?? Poppins,
        ));
  }
}


// Font Weights and Their Uses:
// w100 (Thin): Very thin and light weight, often used for very fine text or styling that requires minimal emphasis.
// w200 (ExtraLight): Slightly thicker than w100, used for text that needs to be light but still a bit more legible.
// w300 (Light): Commonly used for lighter text, like in subtitles or secondary text.
// w400 (Regular): Standard weight, used for the primary body text.
// w500 (Medium): Slightly heavier than w400, used for text that needs a bit more emphasis without being too bold.
// w600 (SemiBold): Used for emphasis in headings or text that needs to stand out more.
// w700 (Bold): Heavier weight, often used for strong emphasis or headings.
// w800 (ExtraBold): Very thick, used for prominent emphasis.
// w900 (Black): The heaviest weight, used for the most prominent emphasis or display text.