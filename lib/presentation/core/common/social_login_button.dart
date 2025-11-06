import 'package:flutter/material.dart';
import 'package:mq_apps/presentation/core/common/social_button.dart';
import 'package:mq_apps/presentation/core/utils/constant/app_string.dart';
import 'package:mq_apps/presentation/core/utils/constant/image_string.dart';
import 'package:mq_apps/presentation/core/utils/constant/dimension_string.dart';

class SocialLoginButton extends StatelessWidget {
  const SocialLoginButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final iconWidget = Image.asset(
      AppImageStrings.googleLogoUrl,
      height: AppDimens.socialIconSize,
      width: AppDimens.socialIconSize,
    );

    return SocialButton(
      iconWidget: iconWidget,
      text: AppStrings.loginWithGoogle,
    );
  }
}