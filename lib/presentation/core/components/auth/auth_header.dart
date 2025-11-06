import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/presentation/core/utils/constant/image_string.dart';
import 'package:mq_apps/presentation/core/utils/constant/style_string.dart';
import 'package:mq_apps/presentation/core/utils/constant/dimension_string.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeader({
    Key? key,
    required this.title,
    required this.subtitle,
  }) : super(key: key);

  static final TextStyle _titleStyle = TextStyle(
    fontSize: AppDimens.fontTitle,
    fontWeight: FontWeight.bold,
    color: AppColors.textWhite,
  );

  static final TextStyle _subtitleStyle = TextStyle(
    fontSize: AppDimens.fontM,
    color: AppColors.textWhite,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: AppDimens.spaceXL),
        Image.asset(
          AppImageStrings.logo,
          height: 50.h,
          fit: BoxFit.contain,
        ),
        SizedBox(height: AppDimens.spaceL),
        Text(
          title,
          textAlign: TextAlign.center,
          style: _titleStyle,
        ),
        SizedBox(height: AppDimens.spaceXS),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: _subtitleStyle,
        ),
      ],
    );
  }
}
