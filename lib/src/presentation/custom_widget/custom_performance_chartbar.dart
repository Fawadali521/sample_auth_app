import '../../common/index.dart';

class CustomPerformanceChartBar extends StatelessWidget {
  const CustomPerformanceChartBar({
    super.key,
    required this.score,
    required this.date,
    this.isCurrent = false,
  });
  final String score;
  final String date;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    final double height = double.parse(score) * 20;
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          height: height.h,
          width: 65.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
            gradient: isCurrent
                ? LinearGradient(
                    colors: [
                      Theme.of(context).primaryColor,
                      ColorLight.blue,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  )
                : null,
            color: isCurrent ? null : Theme.of(context).cardColor,
          ),
          alignment: Alignment.topCenter,
          child: Padding(
            padding: EdgeInsets.only(top: SPACE12.h),
            child: Text(
              score,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: isCurrent
                        ? Theme.of(context).scaffoldBackgroundColor
                        : Theme.of(context).highlightColor,
                  ),
            ),
          ),
        ),
        SPACE8.h.ph,
        Text(
          date,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 10.sp,
                fontWeight: FontWeight.w700,
              ),
        ),
      ],
    );
  }
}
