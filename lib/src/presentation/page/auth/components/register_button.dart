import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:haptic_feedback/haptic_feedback.dart';

import '../../../../common/routes.dart';
import '../../../../common/strings.dart';

class RegisterButton extends StatelessWidget {
  final String? title;
  const RegisterButton({this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: Theme.of(context).textTheme.headlineSmall,
        children: [
          TextSpan(
            text: title ?? alreadyhaveaccount,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Theme.of(context).primaryColorDark,
                ),
          ),
          TextSpan(
            text: title == null ? login : SignUp,
            recognizer: TapGestureRecognizer()
              ..onTap = () async {
                await Haptics.vibrate(HapticsType.selection);
                // ignore: use_build_context_synchronously
                GoRouter.of(context).replace(title == null
                    ? AppRoutes.LOGIN_ROUTE_PATH
                    : AppRoutes.SIGNUP_ROUTE_PATH);
              },
          ),
        ],
      ),
    );
  }
}
