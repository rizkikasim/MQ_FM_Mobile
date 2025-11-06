import 'package:flutter/material.dart';
import 'package:mq_apps/presentation/core/utils/constant/style_string.dart';
import 'package:mq_apps/presentation/core/utils/constant/dimension_string.dart';

class AuthButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? textColor;

  const AuthButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
  }) : super(key: key);

  static final TextStyle _defaultTextStyle = TextStyle(
    fontSize: AppDimens.fontXL,
    color: AppColors.textWhite,
    fontWeight: FontWeight.w600,
  );

  @override
  Widget build(BuildContext context) {
    final buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: backgroundColor ?? AppColors.loginButton,
      padding: EdgeInsets.symmetric(vertical: AppDimens.paddingVButton),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.borderRadiusM),
      ),
      elevation: AppDimens.elevationNone,
    );

    return ElevatedButton(
      onPressed: onPressed,
      style: buttonStyle,
      child: Text(
        text,
        style: _defaultTextStyle.copyWith(
          color: textColor ?? AppColors.textWhite,
        ),
      ),
    );
  }
}
