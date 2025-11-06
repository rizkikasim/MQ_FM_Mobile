import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/application/auth/admin/login_admin_auth_bloc/login_admin_auth_bloc.dart';
import 'package:mq_apps/domain/core/constant/preference_constants.dart';
import 'package:mq_apps/domain/core/helper/preference_helper.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/login_admin_auth.dart';
import 'package:mq_apps/presentation/core/components/auth/auth_app_bar.dart';
import 'package:mq_apps/presentation/core/components/auth/auth_button.dart';
import 'package:mq_apps/presentation/core/components/auth/auth_header.dart';
import 'package:mq_apps/presentation/core/shared/form/email_field.dart';
import 'package:mq_apps/presentation/core/common/or_divider.dart';
import 'package:mq_apps/presentation/core/common/password_field.dart';
import 'package:mq_apps/presentation/core/common/sign_up_link.dart';
import 'package:mq_apps/presentation/core/common/social_login_button.dart';
import 'package:mq_apps/presentation/core/utils/constant/app_string.dart';
import 'package:mq_apps/presentation/core/utils/constant/dimension_string.dart';
import 'package:mq_apps/presentation/routes/app_router.dart';
import 'package:mq_apps/presentation/routes/app_router_path.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final ValueNotifier<bool> _obscurePasswordNotifier = ValueNotifier(true);
  final TapGestureRecognizer _signUpTapRecognizer = TapGestureRecognizer();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _signUpTapRecognizer.onTap = () {
      appRouter.router.go(RoutePaths.register);
    };
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _obscurePasswordNotifier.dispose();
    _signUpTapRecognizer.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    _obscurePasswordNotifier.value = !_obscurePasswordNotifier.value;
  }

  void _onLoginPressed(BuildContext context) {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email dan password tidak boleh kosong')),
      );
      return;
    }

    context.read<LoginAdminAuthBloc>().add(
          LoginAdminAuthEvent.loginAdmin(email: email, password: password),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AuthAppBar(backRouteName: 'selectPage'),
      body: BlocConsumer<LoginAdminAuthBloc, LoginAdminAuthState>(
        listener: (context, state) async {
          await state.maybeWhen(
            loadSuccess: (LoginAdminAuth data) async {
              final token = data.token ?? '';
              final username = data.username ?? '';

              // ✅ simpan token ke SharedPreferences
              if (token.isNotEmpty) {
                await addStringToPreference(
                  key: PreferenceConstants.accessToken,
                  value: token,
                );
              }

              // (opsional) simpan username juga
              if (username.isNotEmpty) {
                await addStringToPreference(
                  key: 'username',
                  value: username,
                );
              }

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Login berhasil, selamat datang $username',
                  ),
                ),
              );

              await Future.delayed(const Duration(milliseconds: 400));
              if (context.mounted) {
                appRouter.router.go(RoutePaths.bottomNavBar);
              }
            },
            loadFailure: (failure) async {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(failure.message ?? 'Login gagal')),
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

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: AppDimens.paddingHScreen),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AuthHeader(
                  title: AppStrings.welcomeBack,
                  subtitle: AppStrings.loginSubtitle,
                ),
                SizedBox(height: AppDimens.spaceXXL),

                EmailField(controller: _emailController),
                SizedBox(height: AppDimens.spaceM),
                PasswordField(
                  controller: _passwordController,
                  obscureNotifier: _obscurePasswordNotifier,
                  toggleCallback: _togglePasswordVisibility,
                ),

                SizedBox(height: AppDimens.spaceL),
                AuthButton(
                  text: isLoading ? 'Loading...' : AppStrings.login,
                  onPressed: isLoading ? null : () => _onLoginPressed(context),
                ),

                SizedBox(height: AppDimens.spaceL),
                const OrDivider(),
                SizedBox(height: AppDimens.spaceL),
                const SocialLoginButton(),
                SizedBox(height: AppDimens.spaceXXL),
                SignUpLink(recognizer: _signUpTapRecognizer),
                SizedBox(height: AppDimens.spaceXL),
              ],
            ),
          );
        },
      ),
    );
  }
}
