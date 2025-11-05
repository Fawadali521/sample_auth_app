import '../../common/index.dart';

class CustomAlignmentColor extends StatelessWidget {
  const CustomAlignmentColor({
    super.key,
    required this.alignment,
    required this.width,
    this.height,
  });
  final AlignmentGeometry alignment;
  final double width;
  final double? height;
  @override
  Widget build(BuildContext context) {
    return AnimatedAlign(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      alignment: alignment,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: SPACE4.h),
        width: width,
        height: height ?? SPACE30.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          gradient: LinearGradient(
            colors: [
              ColorLight.blue,
              ColorLight.primary,
            ],
          ),
        ),
      ),
    );
  }
}
