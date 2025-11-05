import '../../common/index.dart';

class NotesContainer extends StatelessWidget {
  final TextEditingController controller;
  final bool isVisible;
  final FocusNode focusNode;

  const NotesContainer({
    super.key,
    required this.controller,
    required this.isVisible,
    required this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    if (!isVisible) return SizedBox.shrink();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: SPACE20.w, vertical: SPACE12.h),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(30.w),
        border: Border.all(
          color: Theme.of(context).highlightColor,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).highlightColor,
            blurRadius: 5,
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            Notes,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SPACE10.h.ph,
          CustomSimpleDivider(),
          SPACE10.h.ph,
          TextField(
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: ColorLight.textBlack,
                  fontWeight: FontWeight.w500,
                ),
            focusNode: focusNode,
            controller: controller,
            maxLines: null,
            keyboardType: TextInputType.multiline,
            decoration: InputDecoration.collapsed(
              hintText: 'Add notes...',
            ),
          ),
          SPACE16.h.ph,
        ],
      ),
    );
  }
}
