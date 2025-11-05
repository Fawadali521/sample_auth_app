import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:haptic_feedback/haptic_feedback.dart';

import '../../../../common/strings.dart';

class TermsAndPolicyText extends StatelessWidget {
  const TermsAndPolicyText({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 270.w,
      child: Center(
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: Theme.of(context).textTheme.labelSmall,
            children: [
              TextSpan(
                text: acceptterms,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).primaryColorDark,
                    fontFamily: Poppins),
              ),
              TextSpan(
                text: privacypolicy,
                recognizer: TapGestureRecognizer()
                  ..onTap = () async {
                    await Haptics.vibrate(HapticsType.selection);
                  },
              ),
              TextSpan(
                text: and,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).primaryColorDark,
                    ),
              ),
              TextSpan(
                text: termsofservices,
                recognizer: TapGestureRecognizer()
                  ..onTap = () async {
                    await Haptics.vibrate(HapticsType.selection);
                  },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
