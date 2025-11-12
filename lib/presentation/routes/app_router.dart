import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/admin_category_item.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/admin_categories.dart';

// ✅ AUTH SCREENS
import 'package:mq_apps/presentation/auth/select_page_screen.dart';
import 'package:mq_apps/presentation/auth/login_screen.dart';
import 'package:mq_apps/presentation/auth/register_screen.dart';
import 'package:mq_apps/presentation/category/detail_category_screen.dart';

// ✅ MAIN NAVIGATION
import 'package:mq_apps/presentation/core/components/navigation/bottom_nav_bar.dart';

// ✅ ONBOARDING
import 'package:mq_apps/presentation/core/components/onboarding/onboarding.dart';

// ✅ PROFILE SCREENS
import 'package:mq_apps/presentation/core/components/profile/edit/edit_screen.dart';
import 'package:mq_apps/presentation/core/components/profile/category/category_screen.dart';
import 'package:mq_apps/presentation/core/shared/app_shell.dart';

// ✅ HOME SCREEN
import 'package:mq_apps/presentation/home/home.dart';

import 'app_router_path.dart';

final appRouter = AppRouter();

class AppRouter {
  late final GoRouter router = GoRouter(
    initialLocation: RoutePaths.onboarding,
    routes: [
      // 🟢 Onboarding
      GoRoute(
        path: RoutePaths.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      // 🟢 Select Page
      GoRoute(
        path: RoutePaths.selectPage,
        name: 'selectPage',
        builder: (context, state) => const SelectPageScreen(),
      ),

      // 🟢 Login
      GoRoute(
        path: RoutePaths.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),

      // 🟢 Register
      GoRoute(
        path: RoutePaths.register,
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),

      // 🟢 Edit Profile
      GoRoute(
        path: RoutePaths.editProfile,
        name: 'editProfile',
        builder: (context, state) => const EditProfileScreen(),
      ),

      // 🟢 Category Detail (dengan parameter)
      GoRoute(
        path: RoutePaths.createCategory,
        name: 'createCategory',
        builder: (context, state) {
          final category = state.extra as AdminCategoryItem?;
          return DetailCategoryScreen(category: category);
        },
      ),

// 🟢 AppShell (root parent)
GoRoute(
  path: '/app',
  name: 'appShell',
  builder: (context, state) => const AppShell(),
),

    ],
  );
}
