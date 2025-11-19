import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mq_apps/domain/core/helper/profile_setting_params.dart';

// AUTH
import 'package:mq_apps/presentation/auth/select_page_screen.dart';
import 'package:mq_apps/presentation/auth/login_screen.dart';
import 'package:mq_apps/presentation/auth/register_screen.dart';

// MAIN NAV
import 'package:mq_apps/presentation/core/components/navigation/bottom_nav_bar.dart';

// ONBOARDING
import 'package:mq_apps/presentation/core/components/onboarding/onboarding.dart';

// PROFILE
import 'package:mq_apps/presentation/core/components/settings/profile_setting.dart';
import 'package:mq_apps/presentation/core/components/settings/edit/edit_screen.dart';
import 'package:mq_apps/presentation/core/shared/app_shell.dart';

// HOME
import 'package:mq_apps/presentation/home/home.dart';

// CATEGORY DETAILS
import 'package:mq_apps/presentation/categories_screen/categories_screen_details.dart';

import 'app_router_path.dart';

final appRouter = AppRouter();

class AppRouter {
  late final GoRouter router = GoRouter(
    initialLocation: RoutePaths.onboarding,
    routes: [
      GoRoute(
        path: RoutePaths.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: RoutePaths.selectPage,
        name: 'selectPage',
        builder: (context, state) => const SelectPageScreen(),
      ),
      GoRoute(
        path: RoutePaths.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.register,
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),

      GoRoute(
        path: '/app',
        name: 'appShell',
        builder: (context, state) => const AppShell(),
      ),

      // ✅ Profile Setting
      GoRoute(
        path: RoutePaths.profileSetting,
        name: 'profileSetting',
        builder: (context, state) {
          final params = state.extra as ProfileSettingParams;
          return ProfileSettingPage(
            username: params.username,
            email: params.email,
            initial: params.initial,
            avatarBg: params.avatarBg,
            avatarText: params.avatarText,
            profileImage: params.profileImage,
          );
        },
      ),

      GoRoute(
        path: '/edit-profile',
        name: 'editProfile',
        builder: (context, state) => const EditScreen(),
      ),

      // ✅ CATEGORY DETAIL PAGE
      GoRoute(
        path: '/category/details',
        name: 'categoryDetails',
        builder: (context, state) {
          final params = state.extra as Map<String, dynamic>?;
          final categoryName = params?['categoryName'] ?? 'Kategori';
          final categoryId = params?['categoryId'] ?? 0;
          return CategoriesScreenDetails(
            categoryName: categoryName,
            categoryId: categoryId,
          );
        },
      ),
    ],
  );
}
