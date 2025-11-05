import '../../common/index.dart';

class CustomScoreItem extends StatelessWidget {
  const CustomScoreItem(
      {super.key,
      required this.title,
      this.score,
      required this.description,
      required this.context,
      required this.isDivider});
  final String title;
  final double? score;
  final String description;
  final BuildContext context;
  final bool isDivider;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            score == null
                ? SizedBox()
                : Container(
                    margin: EdgeInsets.only(left: SPACE10.w),
                    padding: EdgeInsets.symmetric(
                        horizontal: SPACE10.w, vertical: SPACE4.h),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(SPACE10.w),
                    ),
                    child: Text(
                      score.toString(),
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
          ],
        ),
        isDivider
            ? Padding(
                padding: EdgeInsets.symmetric(vertical: SPACE12.h),
                child: CustomSimpleDivider(),
              )
            : SizedBox()
      ],
    );
  }
}
