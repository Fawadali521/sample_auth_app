import '../../common/index.dart';

class CustomReviewPart extends StatelessWidget {
  final String? title;
  final String description;
  const CustomReviewPart({
    super.key,
    this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: SPACE10.h),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [ColorLight.blue, Theme.of(context).primaryColor],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: EdgeInsets.all(2.w),
      child: Container(
        padding:
            EdgeInsets.symmetric(horizontal: SPACE16.w, vertical: SPACE12.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  title == null
                      ? SizedBox()
                      : Text(
                          title ?? "",
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: ColorLight.textBlack,
            ),
          ],
        ),
      ),
    );
  }
}
