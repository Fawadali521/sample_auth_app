import 'package:flutter/material.dart';
import '../../../../common/strings.dart';

class PasswordSuggestion extends StatelessWidget {
  const PasswordSuggestion({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
        text: TextSpan(
          style: Theme.of(context).textTheme.labelSmall,
          children: [
            TextSpan(text: star),
            TextSpan(
              text: passwordmust,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).primaryColorDark,
                  ),
            ),
            TextSpan(
              text: characters8,
            ),
            TextSpan(
              text: withan,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).primaryColorDark,
                  ),
            ),
            TextSpan(
              text: uppercase,
            ),
            TextSpan(
              text: anda,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).primaryColorDark,
                  ),
            ),
            TextSpan(
              text: lowercase,
            ),
            TextSpan(
              text: letteran,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).primaryColorDark,
                  ),
            ),
            TextSpan(
              text: number,
            ),
            TextSpan(
              text: anda,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).primaryColorDark,
                  ),
            ),
            TextSpan(
              text: special,
            ),
          ],
        ),
      ),
    );
  }
}
