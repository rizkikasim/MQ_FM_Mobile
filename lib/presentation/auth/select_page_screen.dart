import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mq_apps/presentation/routes/app_router_path.dart';

const Color _kGoldColor = Color(0xFFC0A958);
const Color _kDarkGoldText = Color(0xFF423817);
const Color _kLightGreyButton = Color(0xFFE9E9E9);
const Color _kDarkGreyText = Color(0xFF333333);
const String _kBackgroundImagePath = "assets/images/img_mosque_onboarding.webp";

const double _kHorizontalPadding = 24.0;
const double _kVerticalPadding = 50.0;
const double _kButtonVerticalPadding = 16.0;
const double _kButtonBorderRadius = 30.0;
const double _kButtonFontSize = 16.0;
const double _kButtonSpacing = 16.0;
const double _kButtonOutlineWidth = 1.5;

class SelectPageScreen extends StatelessWidget {
  const SelectPageScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [_BackgroundImage(), _ButtonSection()],
      ),
    );
  }
}

class _BackgroundImage extends StatelessWidget {
  const _BackgroundImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(_kBackgroundImagePath),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class _ButtonSection extends StatelessWidget {
  const _ButtonSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: _kHorizontalPadding.w,
          vertical: _kVerticalPadding.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _CustomButton(
              text: "Login MQFM",
              onPressed: () => context.go(RoutePaths.login),
              backgroundColor: _kGoldColor,
              textColor: _kDarkGoldText,
            ),
            SizedBox(height: _kButtonSpacing.h),
            _CustomButton(
              text: "Register MQFM",
              onPressed: () => context.go(RoutePaths.register),
              outlineColor: _kGoldColor,
              textColor: _kGoldColor,
            ),
            SizedBox(height: _kButtonSpacing.h),
            _CustomButton(
              text: "Masuk Sebagai Tamu",
              onPressed: () => context.go(RoutePaths.bottomNavBar),
              backgroundColor: _kLightGreyButton,
              textColor: _kDarkGreyText,
            ),
          ],
        ),
      ),
    );
  }
}

class _CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color textColor;
  final Color? backgroundColor;
  final Color? outlineColor;

  const _CustomButton({
    Key? key,
    required this.text,
    required this.onPressed,
    required this.textColor,
    this.backgroundColor,
    this.outlineColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final buttonPadding = EdgeInsets.symmetric(
      vertical: _kButtonVerticalPadding.h,
    );
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(_kButtonBorderRadius.r),
    );
    final textStyle = TextStyle(
      color: textColor,
      fontSize: _kButtonFontSize.sp,
      fontWeight: FontWeight.w600,
    );

    return SizedBox(
      width: double.infinity,
      child: (backgroundColor != null)
          ? ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: backgroundColor,
                padding: buttonPadding,
                shape: buttonShape,
              ),
              child: Text(text, style: textStyle),
            )
          : OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: outlineColor!,
                  width: _kButtonOutlineWidth.w,
                ),
                padding: buttonPadding,
                shape: buttonShape,
              ),
              child: Text(text, style: textStyle),
            ),
    );
  }
}
