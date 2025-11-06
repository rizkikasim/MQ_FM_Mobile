import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/application/auth/admin/register_admin_auth_bloc/register_admin_auth_bloc.dart';
import 'package:mq_apps/application/auth/admin/admin_auth_bloc/me_admin_auth_bloc.dart';
import 'package:mq_apps/domain/core/constant/preference_constants.dart';
import 'package:mq_apps/domain/core/helper/preference_helper.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/register_admin_auth.dart';
import 'package:mq_apps/presentation/core/components/auth/auth_app_bar.dart';
import 'package:mq_apps/presentation/core/components/auth/auth_button.dart';
import 'package:mq_apps/presentation/core/components/auth/auth_header.dart';
import 'package:mq_apps/presentation/core/shared/form/email_field.dart';
import 'package:mq_apps/presentation/core/common/or_divider.dart';
import 'package:mq_apps/presentation/core/common/password_field.dart';
import 'package:mq_apps/presentation/core/common/sign_in_link.dart';
import 'package:mq_apps/presentation/core/common/social_login_button.dart';
import 'package:mq_apps/presentation/core/shared/form/form_text_field.dart';
import 'package:mq_apps/presentation/core/utils/constant/app_string.dart';
import 'package:mq_apps/presentation/core/utils/constant/dimension_string.dart';
import 'package:mq_apps/presentation/routes/app_router.dart';
import 'package:mq_apps/presentation/routes/app_router_path.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final ValueNotifier<bool> _obscurePasswordNotifier = ValueNotifier(true);
  final TapGestureRecognizer _signInTapRecognizer = TapGestureRecognizer();

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _signInTapRecognizer.onTap = () {
      appRouter.router.go(RoutePaths.login);
    };
  }

  @override
  void dispose() {
    _obscurePasswordNotifier.dispose();
    _signInTapRecognizer.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    _obscurePasswordNotifier.value = !_obscurePasswordNotifier.value;
  }

  void _onRegisterPressed(BuildContext context) {
    final username = _usernameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (username.isEmpty || email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Semua field harus diisi')),
      );
      return;
    }

    context.read<RegisterAdminAuthBloc>().add(
          RegisterAdminAuthEvent.registerAdmin(
            username: username,
            email: email,
            password: password,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AuthAppBar(backRouteName: 'selectPage'),
      body: BlocConsumer<RegisterAdminAuthBloc, RegisterAdminAuthState>(
        listener: (context, state) async {
          await state.maybeWhen(
            loadSuccess: (RegisterAdminAuth data) async {
              final token = data.token ?? '';
              final username = data.username ?? '';

              // ✅ simpan token & username ke SharedPreferences (seperti login)
              if (token.isNotEmpty) {
                await addStringToPreference(
                  key: PreferenceConstants.accessToken,
                  value: token,
                );
              }

              if (username.isNotEmpty) {
                await addStringToPreference(
                  key: 'username',
                  value: username,
                );
              }

              // ✅ langsung panggil profil admin (seperti login)
              context
                  .read<MeAdminAuthBloc>()
                  .add(const MeAdminAuthEvent.getAdminProfile());

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Pendaftaran berhasil, selamat datang $username',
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
                SnackBar(content: Text(failure.message ?? 'Pendaftaran gagal')),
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
                  title: AppStrings.createAccount,
                  subtitle: AppStrings.registerSubtitle,
                ),
                SizedBox(height: AppDimens.spaceXXL),

                FormTextField(
                  controller: _usernameController,
                  hint: AppStrings.usernameHint,
                  prefixIcon: Icons.person_outline,
                ),
                SizedBox(height: AppDimens.spaceM),

                EmailField(controller: _emailController),
                SizedBox(height: AppDimens.spaceM),

                PasswordField(
                  controller: _passwordController,
                  obscureNotifier: _obscurePasswordNotifier,
                  toggleCallback: _togglePasswordVisibility,
                ),
                SizedBox(height: AppDimens.spaceL),

                AuthButton(
                  text: isLoading ? 'Loading...' : AppStrings.signUp,
                  onPressed: isLoading ? null : () => _onRegisterPressed(context),
                ),

                SizedBox(height: AppDimens.spaceL),
                const OrDivider(),
                SizedBox(height: AppDimens.spaceL),
                const SocialLoginButton(),
                SizedBox(height: AppDimens.spaceXXL),
                SignInLink(recognizer: _signInTapRecognizer),
                SizedBox(height: AppDimens.spaceXL),
              ],
            ),
          );
        },
      ),
    );
  }
}
