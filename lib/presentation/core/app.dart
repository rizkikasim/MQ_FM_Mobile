import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

// 🧱 Auth Blocs
import 'package:mq_apps/application/auth/admin/admin_auth_bloc/me_admin_auth_bloc.dart';
import 'package:mq_apps/application/auth/admin/login_admin_auth_bloc/login_admin_auth_bloc.dart';
import 'package:mq_apps/application/auth/admin/logout_admin_auth.bloc/logout_admin_auth_bloc.dart';
import 'package:mq_apps/application/auth/admin/register_admin_auth_bloc/register_admin_auth_bloc.dart';
import 'package:mq_apps/application/auth/admin/update_admin_auth_bloc/update_admin_auth_bloc.dart';
import 'package:mq_apps/application/auth/user/login_auth_bloc/login_auth_bloc.dart';
import 'package:mq_apps/application/auth/user/register_auth_bloc/register_auth_bloc.dart';

// 🎧 Category Blocs
import 'package:mq_apps/application/podcast/category/create_admin_category_bloc/create_admin_category_bloc.dart';
import 'package:mq_apps/application/podcast/category/admin_category_bloc/admin_category_bloc.dart';

// 🕌 Prayer Bloc
import 'package:mq_apps/application/prayer/prayer_bloc/prayer_bloc.dart';
import 'package:mq_apps/domain/repository/prayer/prayer_repositories.dart';
import 'package:mq_apps/infrastructure/interface/prayer/i_prayer_repositories.dart';

// ⚙️ Core
import 'package:mq_apps/locator.dart';
import 'package:mq_apps/presentation/routes/app_router.dart';
import 'package:mq_apps/depedencies.dart'; // ✅ biar bisa pakai locator

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MultiBlocProvider(
          providers: [
            // 🔹 PrayerBloc
            BlocProvider(create: (_) => PrayerBloc(PrayerRepository())),

            // 🔹 Login Admin Bloc
            BlocProvider(create: (_) => locator<LoginAdminAuthBloc>()),

            // 🔹 Me Admin Bloc
            BlocProvider(create: (_) => locator<MeAdminAuthBloc>()),

            // 🔹 Update Admin Bloc
            BlocProvider(create: (_) => locator<UpdateAdminAuthBloc>()),

            // 🔹 Register Admin Bloc
            BlocProvider(create: (_) => locator<RegisterAdminAuthBloc>()),

            // ✅ Logout Admin Bloc
            BlocProvider(create: (_) => locator<LogoutAdminAuthBloc>()),

            // ✅ Create Admin Category Bloc
            BlocProvider(create: (_) => locator<CreateAdminCategoryBloc>()),

            // ✅ Admin Category Bloc (Get All Category)
            BlocProvider(create: (_) => locator<AdminCategoryBloc>()),

            BlocProvider(create: (_) => locator<RegisterAuthBloc>()),

            BlocProvider(create: (_) => locator<LoginAuthBloc>()),
          ],
          child: MaterialApp.router(
            title: 'MQFM',
            debugShowCheckedModeBanner: false,
            routerConfig: appRouter.router,
            theme: ThemeData(
              brightness: Brightness.dark,
              scaffoldBackgroundColor: const Color(0xFF111111),
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.deepPurple,
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
              fontFamily: 'Grenda',
            ),
          ),
        );
      },
    );
  }
}
