import 'package:lingoacademy/src/common/index.dart';

class CustomPartChoice extends StatelessWidget {
  const CustomPartChoice(
      {super.key,
      required this.isSelect,
      this.isCorect,
      required this.title,
      required this.description,
      required this.onTap,
      this.margin});

  final bool isSelect;
  final bool? isCorect;
  final String title;
  final String description;
  final VoidCallback onTap;
  final EdgeInsetsGeometry? margin;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: margin,
        padding:
            EdgeInsets.symmetric(horizontal: SPACE20.w, vertical: SPACE16.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(RADIUS20),
          color: isSelect
              ? isCorect == null
                  ? Theme.of(context).scaffoldBackgroundColor
                  : isCorect == true
                      ? Theme.of(context).dividerColor
                      : ColorLight.redLight
              : Theme.of(context).dividerColor,
          border: Border.all(
            color: isSelect
                ? isCorect == null
                    ? Theme.of(context).highlightColor
                    : isCorect == true
                        ? Theme.of(context).primaryColor
                        : ColorLight.error
                : Theme.of(context).dividerColor,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "$title  ",
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    TextSpan(
                      text: description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 16.sp,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: SPACE12.w),
            Icon(
              isSelect
                  ? isCorect == null
                      ? Icons.circle_outlined
                      : isCorect == true
                          ? Icons.check_circle
                          : Icons.cancel
                  : Icons.circle_outlined,
              color: isSelect
                  ? isCorect == null
                      ? ColorLight.textBlack
                      : isCorect == true
                          ? Theme.of(context).primaryColor
                          : ColorLight.error
                  : ColorLight.textBlack,
              size: ICONSIZE24.w,
            ),
          ],
        ),
      ),
    );
  }
}
