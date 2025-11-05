import '../../common/index.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    super.key,
    required this.onTap,
    required this.text,
    this.isActive = true,
  });
  final VoidCallback onTap;
  final String text;
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Center(
        child: Text(
          text,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: isActive
                    ? ColorLight.background
                    : Theme.of(context).highlightColor,
              ),
        ),
      ),
    );
  }
}
