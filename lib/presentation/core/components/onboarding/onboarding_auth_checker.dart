import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mq_apps/locator.dart';
import 'package:mq_apps/infrastructure/interface/auth/admin/i_me_admin_auth_repositories.dart';
import 'package:mq_apps/domain/core/constant/preference_constants.dart';
import 'package:mq_apps/domain/core/helper/preference_helper.dart';
import 'package:mq_apps/presentation/routes/app_router_path.dart';

Future<void> checkAuthAndRedirect(BuildContext context) async {
  final token =
      await getStringValuesPreference(key: PreferenceConstants.accessToken);

  if (token == null || token.isEmpty) return;

  final repo = locator<IMeAdminAuthRepository>();
  final result = await repo.getAdminProfile();

  result.fold(
    (failure) async {
      await removePreference(key: PreferenceConstants.accessToken);
      if (context.mounted) context.go(RoutePaths.login);
    },
    (_) {
      if (context.mounted) context.go(RoutePaths.bottomNavBar);
    },
  );
}
