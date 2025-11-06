import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/presentation/core/utils/constant/dimension_string.dart';
import 'package:mq_apps/presentation/core/utils/constant/style_string.dart';

class SocialButton extends StatelessWidget {
  final Widget iconWidget;
  final String text;
  final VoidCallback? onPressed; // Tambahkan onPressed jika ingin bisa diinteraksi

  const SocialButton({
    Key? key,
    required this.iconWidget,
    required this.text,
    this.onPressed, // Biarkan null untuk default behavior
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed ?? () { print("Social button pressed: $text"); }, // Default action
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.socialButtonBg, // Gunakan warna yang sudah didefinisikan
        foregroundColor: AppColors.textWhite, // Warna teks
        padding: EdgeInsets.symmetric(vertical: AppDimens.paddingVButton),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.borderRadiusM),
          side: BorderSide(color: AppColors.socialButtonBorder), // Gunakan warna border
        ),
        elevation: AppDimens.elevationNone,
      ),
      icon: iconWidget,
      label: Text(
        text,
        style: TextStyle(
          fontSize: AppDimens.fontM,
          color: AppColors.textWhite,
        ),
      ),
    );
  }
}