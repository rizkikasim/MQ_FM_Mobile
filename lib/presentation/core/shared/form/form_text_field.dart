import 'package:flutter/material.dart';
import 'package:mq_apps/presentation/core/utils/constant/dimension_string.dart';
import 'package:mq_apps/presentation/core/utils/constant/style_string.dart';

class FormTextField extends StatelessWidget {
  final TextEditingController? controller; // ✅ tambahkan controller
  final String hint;
  final IconData prefixIcon;
  final bool isPassword;
  final bool? isObscured;
  final VoidCallback? onToggleObscure;
  final TextInputType? keyboardType; // optional: biar bisa override type input

  const FormTextField({
    super.key,
    this.controller, // ✅
    required this.hint,
    required this.prefixIcon,
    this.isPassword = false,
    this.isObscured,
    this.onToggleObscure,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller, // ✅ pasang controller di sini
      obscureText: isPassword ? (isObscured ?? false) : false,
      keyboardType: keyboardType ?? TextInputType.text,
      style: const TextStyle(color: AppColors.textDarkGrey),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.textHint),
        prefixIcon: Icon(prefixIcon, color: AppColors.icon),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  (isObscured ?? false)
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: AppColors.icon,
                ),
                onPressed: onToggleObscure,
              )
            : null,
        filled: true,
        fillColor: AppColors.textWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.borderRadiusM),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.borderRadiusM),
          borderSide: BorderSide(
            color: AppColors.loginButton,
            width: AppDimens.borderWidthM,
          ),
        ),
      ),
    );
  }
}
