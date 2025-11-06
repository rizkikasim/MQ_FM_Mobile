import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mq_apps/presentation/core/utils/constant/style_string.dart';
import 'package:mq_apps/presentation/core/utils/constant/dimension_string.dart';

class AuthAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? backRouteName;
  final Color? iconColor;

  const AuthAppBar({
    Key? key,
    this.backRouteName,
    this.iconColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: AppDimens.elevationNone,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back,
          color: iconColor ?? AppColors.textWhite,
        ),
        onPressed: () {
          if (backRouteName != null) {
            context.goNamed(backRouteName!);
          } else {
            context.pop();
          }
        },
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
