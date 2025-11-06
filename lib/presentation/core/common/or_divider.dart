import 'package:flutter/material.dart';
import 'package:mq_apps/presentation/core/utils/constant/app_string.dart';
import 'package:mq_apps/presentation/core/utils/constant/style_string.dart';
import 'package:mq_apps/presentation/core/utils/constant/dimension_string.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({Key? key}) : super(key: key);

  static const Divider _divider = Divider(color: AppColors.divider);

  static final TextStyle _orTextStyle = TextStyle(
    color: AppColors.icon,
    fontSize: AppDimens.fontS,
  );

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(horizontal: AppDimens.paddingHOr);

    return Row(
      children: [
        const Expanded(child: _divider),
        Padding(
          padding: padding,
          child: Text(
            AppStrings.orSeparator,
            style: _orTextStyle,
          ),
        ),
        const Expanded(child: _divider),
      ],
    );
  }
}