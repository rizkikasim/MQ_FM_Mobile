import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mq_apps/application/auth/user/login_auth_bloc/login_auth_bloc.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/domain/core/constant/preference_constants.dart';
import 'package:mq_apps/domain/core/helper/preference_helper.dart';
import 'package:mq_apps/infrastructure/entities/auth/user/auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isPasswordVisible = false;
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();

  final Color kPrimaryColor = const Color(0xFFFFD600);
  final Color kTextFieldColor = const Color(0xFF2C2C2E);
  final Color kSecondaryTextColor = Colors.grey;
  final Color kPrimaryTextColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginAuthBloc, LoginAuthState>(
      listener: (context, state) async {
        await state.maybeWhen(
          loadSuccess: (UserAuth data) async {
            final d = data.data;
            final token = d?.token ?? '';
            final username = d?.username ?? '';

            if (token.isNotEmpty) {
              await addStringToPreference(
                key: PreferenceConstants.accessToken,
                value: token,
              );
            }

            if (username.isNotEmpty) {
              await addStringToPreference(
                key: PreferenceConstants.username,
                value: username,
              );
            }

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
              SnackBar(content: Text('✅ Welcome back, $username!')),
            );

            await Future.delayed(const Duration(milliseconds: 300));
            if (context.mounted) context.go('/app');
          },
          loadFailure: (Failure failure) async {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('❌ ${failure.message ?? "Login gagal"}'),
              ),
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
                      'Sign In',
                      style: TextStyle(
                        color: kPrimaryTextColor,
                        fontSize: 32.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      'Hi! Welcome back, you\'ve been missed',
                      style: TextStyle(
                        color: kSecondaryTextColor,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 48.h),

                    // --- Identifier ---
                    Text(
                      'Email / Username / Phone',
                      style: TextStyle(color: kPrimaryTextColor, fontSize: 16.sp),
                    ),
                    SizedBox(height: 8.h),
                    _buildTextField(
                      controller: _identifierController,
                      hint: 'Enter your identifier',
                      obscureText: false,
                    ),
                    SizedBox(height: 20.h),

                    // --- Password ---
                    Text(
                      'Password',
                      style: TextStyle(color: kPrimaryTextColor, fontSize: 16.sp),
                    ),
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
                    SizedBox(height: 12.h),

                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(
                            color: kPrimaryColor,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 24.h),

                    // --- Sign In Button ---
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                context.read<LoginAuthBloc>().add(
                                      LoginAuthEvent.login(
                                        identifier: _identifierController.text.trim(),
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
                                'Sign In',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                    SizedBox(height: 40.h),

                    // --- Sign Up link ---
                    Center(
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(
                            color: kSecondaryTextColor,
                            fontSize: 14.sp,
                          ),
                          children: [
                            const TextSpan(text: "Don't have an account? "),
                            TextSpan(
                              text: 'Sign up',
                              style: TextStyle(
                                color: kPrimaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () => context.go('/register'),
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
