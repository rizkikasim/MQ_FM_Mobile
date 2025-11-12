import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mq_apps/application/auth/user/register_auth_bloc/register_auth_bloc.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/domain/core/constant/preference_constants.dart';
import 'package:mq_apps/domain/core/helper/preference_helper.dart';
import 'package:mq_apps/infrastructure/entities/auth/user/auth.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _isPasswordVisible = false;

  final Color kPrimaryColor = const Color(0xFFFFD600);
  final Color kTextFieldColor = const Color(0xFF2C2C2E);
  final Color kSecondaryTextColor = Colors.grey;
  final Color kPrimaryTextColor = Colors.white;

  final _usernameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterAuthBloc, RegisterAuthState>(
      listener: (context, state) async {
        await state.maybeWhen(
          loadSuccess: (UserAuth data) async {
            final d = data.data;
            final token = d?.token ?? '';
            final username = d?.username ?? '';

            // token
            if (token.isNotEmpty) {
              await addStringToPreference(
                key: PreferenceConstants.accessToken,
                value: token,
              );
            }

            // username
            if (username.isNotEmpty) {
              await addStringToPreference(
                key: PreferenceConstants.username,
                value: username,
              );
            }

            // ProfileTheme → simpan ke preferences
            final theme = d?.profileTheme;
            if (theme != null) {
              await addStringToPreference(
                key: PreferenceConstants.profileInitial,
                value: theme.initial ?? '',
              );
              await addStringToPreference(
                key: PreferenceConstants.profilePrimaryColor,
                value: theme.primaryColor ?? '',
              );
              await addStringToPreference(
                key: PreferenceConstants.profileBackgroundTop,
                value: theme.backgroundTop ?? '',
              );
              await addStringToPreference(
                key: PreferenceConstants.profileBackgroundDown,
                value: theme.backgroundDown ?? '',
              );
              await addStringToPreference(
                key: PreferenceConstants.profileTextColor,
                value: theme.textColor ?? '',
              );
            }

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('✅ Register berhasil, selamat datang $username')),
            );

            // masuk ke AppShell
            await Future.delayed(const Duration(milliseconds: 400));
            if (context.mounted) context.go('/app');
          },
          loadFailure: (Failure failure) async {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('❌ ${failure.message ?? "Register gagal"}')),
            );
          },
          orElse: () async {},
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loadInProgress: () => true,
          orElse: () => false,
        );

        return Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 50.h),

                    Text(
                      'Create Account',
                      style: TextStyle(
                        color: kPrimaryTextColor,
                        fontSize: 32.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      'Join us and start your journey',
                      style: TextStyle(
                        color: kSecondaryTextColor,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 48.h),

                    // Username
                    Text('Username', style: TextStyle(color: kPrimaryTextColor, fontSize: 16.sp)),
                    SizedBox(height: 8.h),
                    _buildTextField(
                      controller: _usernameController,
                      hint: 'Enter your Username',
                      obscureText: false,
                    ),
                    SizedBox(height: 20.h),

                    // Phone
                    Text('Phone Number', style: TextStyle(color: kPrimaryTextColor, fontSize: 16.sp)),
                    SizedBox(height: 8.h),
                    _buildTextField(
                      controller: _phoneController,
                      hint: 'Enter your Phone Number',
                      obscureText: false,
                    ),
                    SizedBox(height: 20.h),

                    // Email
                    Text('Email', style: TextStyle(color: kPrimaryTextColor, fontSize: 16.sp)),
                    SizedBox(height: 8.h),
                    _buildTextField(
                      controller: _emailController,
                      hint: 'Enter your Email',
                      obscureText: false,
                    ),
                    SizedBox(height: 20.h),

                    // Password
                    Text('Password', style: TextStyle(color: kPrimaryTextColor, fontSize: 16.sp)),
                    SizedBox(height: 8.h),
                    _buildTextField(
                      controller: _passwordController,
                      hint: 'Enter your Password',
                      obscureText: !_isPasswordVisible,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordVisible
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: kSecondaryTextColor,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      ),
                    ),
                    SizedBox(height: 24.h),

                    // Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                context.read<RegisterAuthBloc>().add(
                                      RegisterAuthEvent.register(
                                        email: _emailController.text.trim(),
                                        username: _usernameController.text.trim(),
                                        phone: _phoneController.text.trim(),
                                        password: _passwordController.text.trim(),
                                      ),
                                    );
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimaryColor,
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: isLoading
                            ? SizedBox(
                                height: 22.w,
                                width: 22.w,
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.black,
                                ),
                              )
                            : Text(
                                'Sign Up',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                    SizedBox(height: 40.h),

                    // Back to Sign In
                    Center(
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(
                            color: kSecondaryTextColor,
                            fontSize: 14.sp,
                          ),
                          children: [
                            const TextSpan(text: "Already have an account? "),
                            TextSpan(
                              text: 'Sign in',
                              style: TextStyle(
                                color: kPrimaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () => context.go('/login'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required bool obscureText,
    Widget? suffixIcon,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      style: TextStyle(color: kPrimaryTextColor, fontSize: 16.sp),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: kSecondaryTextColor),
        filled: true,
        fillColor: kTextFieldColor,
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(
          vertical: 16.h,
          horizontal: 20.w,
        ),
      ),
    );
  }
}
