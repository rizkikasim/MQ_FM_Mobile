import 'package:flutter/material.dart';
import 'package:mq_apps/presentation/core/shared/form/form_text_field.dart';
import 'package:mq_apps/presentation/core/utils/constant/app_string.dart';

class EmailField extends StatelessWidget {
  final TextEditingController? controller; // ✅ tambahkan

  const EmailField({Key? key, this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FormTextField(
      controller: controller, // ✅ gunakan controller
      hint: AppStrings.emailHint,
      prefixIcon: Icons.email_outlined,
    );
  }
}
