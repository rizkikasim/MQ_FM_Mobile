import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

// 🧱 User Auth Blocs
import 'package:mq_apps/application/auth/user/login_auth_bloc/login_auth_bloc.dart';
import 'package:mq_apps/application/auth/user/logout_auth_bloc/logout_auth_bloc.dart';
import 'package:mq_apps/application/auth/user/register_auth_bloc/register_auth_bloc.dart';
import 'package:mq_apps/application/auth/user/update_auth_bloc/update_auth_bloc.dart';
import 'package:mq_apps/application/auth/user/auth_bloc/auth_bloc.dart';

// 🎧 Podcast Blocs
import 'package:mq_apps/application/podcast/category/category_bloc/category_bloc.dart';
import 'package:mq_apps/application/podcast/category/category_by_id_bloc/category_by_id_bloc.dart';
import 'package:mq_apps/application/podcast/audio/audio_podcast_bloc/audio_podcast_bloc.dart';

// 🕌 Prayer Bloc
import 'package:mq_apps/application/prayer/prayer_bloc/prayer_bloc.dart';
import 'package:mq_apps/domain/repository/prayer/prayer_repositories.dart';
import 'package:mq_apps/infrastructure/interface/prayer/i_prayer_repositories.dart';

// ⚙️ Core
import 'package:mq_apps/locator.dart';
import 'package:mq_apps/presentation/routes/app_router.dart';
import 'package:mq_apps/depedencies.dart';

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
            // 🕌 Prayer
            BlocProvider(create: (_) => PrayerBloc(PrayerRepository())),

            // 🧱 Auth
            BlocProvider(create: (_) => locator<RegisterAuthBloc>()),
            BlocProvider(create: (_) => locator<LoginAuthBloc>()),
            BlocProvider(create: (_) => locator<LogoutAuthBloc>()),
            BlocProvider(create: (_) => locator<UpdateAuthBloc>()),
            BlocProvider(create: (_) => locator<AuthBloc>()),

            // 🎧 Podcast
            BlocProvider(create: (_) => locator<CategoryBloc>()),
            BlocProvider(create: (_) => locator<CategoryByIdBloc>()),
            BlocProvider(create: (_) => locator<AudioPodcastBloc>()),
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
