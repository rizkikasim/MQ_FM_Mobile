import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/application/auth/admin/update_admin_auth_bloc/update_admin_auth_bloc.dart';
import 'package:mq_apps/presentation/core/components/profile/edit/edit_profile_button.dart';
import 'package:mq_apps/presentation/core/components/profile/edit/edit_profile_form.dart';
import 'package:mq_apps/presentation/core/components/profile/edit/edit_profile_image_picker.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  File? _profileImage;
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  void _saveProfile() {
    context.read<UpdateAdminAuthBloc>().add(
          UpdateAdminAuthEvent.updateAdmin(
            username: _usernameController.text.isNotEmpty
                ? _usernameController.text
                : null,
            email: _emailController.text.isNotEmpty
                ? _emailController.text
                : null,
            phone: _phoneController.text.isNotEmpty
                ? _phoneController.text
                : null,
            password: _passwordController.text.isNotEmpty
                ? _passwordController.text
                : null,
            confirmPassword: _confirmPasswordController.text.isNotEmpty
                ? _confirmPasswordController.text
                : null,
            profileImage: _profileImage,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final scaffoldColor = Theme.of(context).scaffoldBackgroundColor;

    return Scaffold(
      backgroundColor: scaffoldColor,
      appBar: AppBar(
        title: const Text('Edit Profile'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocConsumer<UpdateAdminAuthBloc, UpdateAdminAuthState>(
        listener: (context, state) {
          state.maybeWhen(
            loadSuccess: (data) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(data.message ?? "Profil berhasil diperbarui ✅")),
              );
              Navigator.pop(context);
            },
            loadFailure: (failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(failure.message ?? "Gagal memperbarui profil"),
                  backgroundColor: Colors.redAccent,
                ),
              );
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            loadInProgress: () => true,
            orElse: () => false,
          );

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  EditProfileImagePicker(
                    imageFile: _profileImage,
                    onImageSelected: (file) => setState(() => _profileImage = file),
                  ),
                  SizedBox(height: 30.h),

                  EditProfileForm(
                    usernameController: _usernameController,
                    emailController: _emailController,
                    phoneController: _phoneController,
                    passwordController: _passwordController,
                    confirmPasswordController: _confirmPasswordController,
                    isPasswordVisible: _isPasswordVisible,
                    isConfirmPasswordVisible: _isConfirmPasswordVisible,
                    onTogglePasswordVisibility: () =>
                        setState(() => _isPasswordVisible = !_isPasswordVisible),
                    onToggleConfirmVisibility: () =>
                        setState(() => _isConfirmPasswordVisible = !_isConfirmPasswordVisible),
                  ),

                  SizedBox(height: 32.h),

                  EditProfileButton(
                    isLoading: isLoading,
                    onPressed: _saveProfile,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
