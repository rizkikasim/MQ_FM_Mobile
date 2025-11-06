import 'package:flutter/material.dart';
import 'package:mq_apps/presentation/core/shared/form/form_text_field.dart';
import 'package:mq_apps/presentation/core/utils/constant/app_string.dart';

class PasswordField extends StatelessWidget {
  final ValueNotifier<bool> obscureNotifier;
  final VoidCallback toggleCallback;
  final TextEditingController? controller; // ✅ tambahkan

  const PasswordField({
    Key? key,
    required this.obscureNotifier,
    required this.toggleCallback,
    this.controller, // ✅ tambahkan
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: obscureNotifier,
      builder: (context, isObscured, child) {
        return FormTextField(
          controller: controller, // ✅ gunakan controller
          hint: AppStrings.passwordHint,
          prefixIcon: Icons.lock_outline,
          isPassword: true,
          isObscured: isObscured,
          onToggleObscure: toggleCallback,
        );
      },
    );
  }
}
