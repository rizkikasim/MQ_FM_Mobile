import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mq_apps/presentation/core/utils/constant/app_string.dart';
import 'package:mq_apps/presentation/core/utils/constant/style_string.dart';
import 'package:mq_apps/presentation/core/utils/constant/dimension_string.dart';

class SignInLink extends StatelessWidget {
  final TapGestureRecognizer recognizer;

  const SignInLink({Key? key, required this.recognizer}) : super(key: key);

  static final TextStyle _baseStyle = TextStyle(
    fontSize: AppDimens.fontS,
    color: AppColors.textWhite,
    fontFamily: 'Poppins',
  );

  static const TextStyle _linkStyle = TextStyle(
    color: AppColors.loginButton,
    fontWeight: FontWeight.bold,
  );

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: _baseStyle,
          children: [
            const TextSpan(text: AppStrings.alreadyHaveAccount),
            TextSpan(
              text: AppStrings.login,
              style: _linkStyle,
              recognizer: recognizer,
            ),
          ],
        ),
      ),
    );
  }
}
