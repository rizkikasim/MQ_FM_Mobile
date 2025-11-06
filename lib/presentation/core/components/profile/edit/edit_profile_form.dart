import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfileForm extends StatelessWidget {
  final TextEditingController usernameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;
  final VoidCallback onTogglePasswordVisibility;
  final VoidCallback onToggleConfirmVisibility;

  const EditProfileForm({
    super.key,
    required this.usernameController,
    required this.emailController,
    required this.phoneController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.isPasswordVisible,
    required this.isConfirmPasswordVisible,
    required this.onTogglePasswordVisibility,
    required this.onToggleConfirmVisibility,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildTextField(usernameController, "Username", Icons.person_outline),
        SizedBox(height: 16.h),
        _buildTextField(emailController, "Email", Icons.email_outlined,
            keyboardType: TextInputType.emailAddress),
        SizedBox(height: 16.h),
        _buildTextField(phoneController, "No. Telepon", Icons.phone_outlined,
            keyboardType: TextInputType.phone),
        SizedBox(height: 16.h),
        _buildPasswordField(passwordController, "Password Baru",
            isPasswordVisible, onTogglePasswordVisibility),
        SizedBox(height: 16.h),
        _buildPasswordField(confirmPasswordController, "Konfirmasi Password",
            isConfirmPasswordVisible, onToggleConfirmVisibility),
      ],
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon,
      {TextInputType keyboardType = TextInputType.text}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(fontSize: 16.sp, color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.white70, size: 22.sp),
        labelText: label,
        labelStyle: TextStyle(color: Colors.white70, fontSize: 15.sp),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildPasswordField(TextEditingController controller, String label,
      bool isVisible, VoidCallback onToggleVisibility) {
    return TextFormField(
      controller: controller,
      obscureText: !isVisible,
      style: TextStyle(fontSize: 16.sp, color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.lock_outline, color: Colors.white70),
        suffixIcon: IconButton(
          icon: Icon(
            isVisible
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: Colors.white70,
          ),
          onPressed: onToggleVisibility,
        ),
        labelText: label,
        labelStyle: TextStyle(color: Colors.white70, fontSize: 15.sp),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
