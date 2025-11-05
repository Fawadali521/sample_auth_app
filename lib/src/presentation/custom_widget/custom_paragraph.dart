import 'package:lingoacademy/src/common/index.dart';

class CustomParagraph extends StatelessWidget {
  final String title;
  final String content;
  final TextStyle? textStylecontent;
  final bool textAlignCenter;
  final Color? titleColor;
  const CustomParagraph({
    super.key,
    required this.title,
    required this.content,
    this.textStylecontent,
    this.textAlignCenter = false,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: RichText(
        textAlign: textAlignCenter ? TextAlign.center : TextAlign.start,
        text: TextSpan(
          children: [
            TextSpan(
              text: '$title ',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: titleColor ?? Theme.of(context).primaryColor,
                  ),
            ),
            TextSpan(
              text: content,
              style: textStylecontent ??
                  Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 16.sp,
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
