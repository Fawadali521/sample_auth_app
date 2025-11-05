import '../../common/index.dart';

class CustomTypeQuestionTextButton extends StatelessWidget {
  const CustomTypeQuestionTextButton({
    super.key,
    required this.onTap,
    required this.text,
    required this.isActive,
    this.isRightMargin = true,
  });
  final VoidCallback onTap;
  final String text;
  final bool isActive;
  final bool isRightMargin;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: isRightMargin ? EdgeInsets.only(right: SPACE20.w) : null,
          padding: EdgeInsets.all(SPACE10.w),
          decoration: BoxDecoration(
            color: isActive
                ? Theme.of(context).scaffoldBackgroundColor
                : Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(SPACE16.r),
            border: Border.all(
              color: isActive
                  ? Theme.of(context).primaryColor
                  : Theme.of(context).cardColor,
              width: 2,
            ),
          ),
          child: Text(
            text,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: ColorLight.textBlack,
                ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
