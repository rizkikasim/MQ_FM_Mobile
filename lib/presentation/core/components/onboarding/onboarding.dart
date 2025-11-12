import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:mq_apps/domain/core/constant/preference_constants.dart';
import 'package:mq_apps/domain/core/helper/preference_helper.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  Future<bool> _checkAuthToken() async {
    final token = await getStringFromPreference(
      key: PreferenceConstants.accessToken,
    );

    if (token != null && token.isNotEmpty) {
      final isExpired = JwtDecoder.isExpired(token);
      if (!isExpired) return true; // token masih valid
      await removeAllValuesPreference(); // kalau expired
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _checkAuthToken(),
      builder: (context, snapshot) {
        // masih loading → splash kecil
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: CircularProgressIndicator(color: Colors.yellow),
            ),
          );
        }

        // kalau token valid → langsung ke dashboard
        if (snapshot.hasData && snapshot.data == true) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.go('/app');
          });
          return const SizedBox.shrink(); // gak render onboarding
        }

        // kalau gak ada token atau expired → tampilkan onboarding
        return _OnboardingContent();
      },
    );
  }
}

class _OnboardingContent extends StatelessWidget {
  final Color kPrimaryColor = const Color(0xFFFFD600);

  const _OnboardingContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          const Spacer(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
            child: Column(
              children: [
                Text(
                  "Login MQFM Now",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 32.h),
                _LoginButton(
                  text: "Login With Email",
                  icon: Icons.mail,
                  iconColor: Colors.red,
                  onPressed: () => context.go('/login'),
                ),
                SizedBox(height: 16.h),
                _LoginButton(
                  text: "Login With Google",
                  icon: FontAwesomeIcons.google,
                  onPressed: () {},
                ),
                SizedBox(height: 16.h),
                _LoginButton(
                  text: "Login as Guest",
                  icon: Icons.person,
                  iconColor: Colors.orange.shade700,
                  onPressed: () => context.go('/app'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LoginButton extends StatelessWidget {
  const _LoginButton({
    required this.text,
    required this.icon,
    this.iconColor,
    required this.onPressed,
  });

  final String text;
  final IconData icon;
  final Color? iconColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10.r),
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: onPressed,
        splashColor: Colors.grey.withOpacity(0.2),
        highlightColor: Colors.transparent,
        child: SizedBox(
          width: double.infinity,
          height: 55.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 20.w),
                child: Icon(
                  icon,
                  color: iconColor ?? Colors.black,
                  size: 24.sp,
                ),
              ),
              Text(
                text,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 20.w),
                child: const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
