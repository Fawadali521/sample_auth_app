import 'package:lingoacademy/src/presentation/custom_widget/custom_alignment_color.dart';
import 'package:lingoacademy/src/presentation/custom_widget/custom_text_button.dart';

import '../../common/index.dart';

// class CustomTestFormate
class CustomTestFormate extends StatelessWidget {
  const CustomTestFormate(
      {super.key, required this.isActiveIndex, required this.onTap});
  final int isActiveIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SPACE24.h.ph,
        Text(
          TestFormat,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        Text(
          TestFormatDescription,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: ColorLight.textBlack,
              ),
        ),
        SPACE16.h.ph,
        Row(
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => Container(
                  width: double.infinity,
                  height: SPACE50.h,
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Stack(
                    children: [
                      // Animated background
                      CustomAlignmentColor(
                        height: SPACE42.h,
                        alignment: isActiveIndex == 0
                            ? Alignment.centerLeft
                            : Alignment.centerRight,
                        width: constraints.maxWidth / 2,
                      ),
                      // Buttons
                      Row(
                        children: List.generate(
                          2,
                          (index) {
                            return Expanded(
                              child: CustomTextButton(
                                onTap: () => onTap(index),
                                isActive: index == isActiveIndex,
                                text: index == 0 ? Academic : General,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        SPACE30.h.ph,
        CustomGradientDivider(),
      ],
    );
  }
}
