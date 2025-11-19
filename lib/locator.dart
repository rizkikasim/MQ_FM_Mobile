import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import 'package:mq_apps/application/auth/user/register_auth_bloc/register_auth_bloc.dart';
import 'package:mq_apps/application/auth/user/login_auth_bloc/login_auth_bloc.dart';
import 'package:mq_apps/application/auth/user/logout_auth_bloc/logout_auth_bloc.dart';
import 'package:mq_apps/application/auth/user/update_auth_bloc/update_auth_bloc.dart';
import 'package:mq_apps/application/auth/user/auth_bloc/auth_bloc.dart';

import 'package:mq_apps/application/podcast/category/category_bloc/category_bloc.dart';
import 'package:mq_apps/application/podcast/category/category_by_id_bloc/category_by_id_bloc.dart';
import 'package:mq_apps/application/podcast/audio/audio_podcast_bloc/audio_podcast_bloc.dart';

import 'package:mq_apps/domain/data/remotes/auth/user/auth_api_service.dart';
import 'package:mq_apps/domain/data/remotes/prayer/prayer_api_service.dart';
import 'package:mq_apps/domain/data/remotes/podcast/category/user/category_api_service.dart';
import 'package:mq_apps/domain/data/remotes/podcast/audio/audio_podcast_api_service.dart';

import 'package:mq_apps/domain/repository/auth/user/auth_repositories.dart';
import 'package:mq_apps/domain/repository/podcast/category/category_repository.dart';
import 'package:mq_apps/domain/repository/podcast/audio/audio_podcast_repository.dart';

import 'package:mq_apps/infrastructure/interface/auth/user/i_auth.dart';
import 'package:mq_apps/infrastructure/interface/podcast/category/i_category_repository.dart';
import 'package:mq_apps/infrastructure/interface/podcast/audio/i_audio_podcast.dart';

import 'package:mq_apps/infrastructure/core/network/api_service.dart';
import 'package:mq_apps/presentation/routes/app_router.dart';

final locator = GetIt.instance;

Future<void> initializeDependencies() async {
  final apiService = ApiService();

  // 🔹 Dio Clients
  locator.registerLazySingleton<Dio>(() => apiService.dioUnauthorizedClient);
  locator.registerLazySingleton<Dio>(
    () => apiService.dioAuthorizedClient,
    instanceName: 'AuthorizedClient',
  );

  // 🔹 Router
  locator.registerLazySingleton(() => AppRouter());

  // 🔹 API Services
  locator.registerLazySingleton<PrayerApiService>(
    () => PrayerApiService(
      locator.get<Dio>(instanceName: 'AuthorizedClient'),
    ),
  );

  locator.registerLazySingleton<AuthApiService>(
    () => AuthApiService(
      locator.get<Dio>(instanceName: 'AuthorizedClient'),
    ),
  );

  locator.registerLazySingleton<CategoryApiService>(
    () => CategoryApiService(
      locator.get<Dio>(instanceName: 'AuthorizedClient'),
    ),
  );

  locator.registerLazySingleton<AudioPodcastApiService>(
    () => AudioPodcastApiService(
      locator.get<Dio>(instanceName: 'AuthorizedClient'),
    ),
  );

  // 🔹 Repositories
  locator.registerLazySingleton<IAuthRepository>(
    () => AuthRepository(),
  );

  locator.registerLazySingleton<ICategoryRepository>(
    () => CategoryRepository(),
  );

  locator.registerLazySingleton<IAudioPodcastRepository>(
    () => AudioPodcastRepository(),
  );

  // 🔹 Auth Blocs
  locator.registerFactory(
    () => RegisterAuthBloc(locator<IAuthRepository>()),
  );
  locator.registerFactory(
    () => LoginAuthBloc(locator<IAuthRepository>()),
  );
  locator.registerFactory(
    () => LogoutAuthBloc(locator<IAuthRepository>()),
  );
  locator.registerFactory(
    () => UpdateAuthBloc(locator<IAuthRepository>()),
  );
  locator.registerFactory(
    () => AuthBloc(locator<IAuthRepository>()),
  );

  // 🔹 Category Blocs
  locator.registerFactory(
    () => CategoryBloc(locator<ICategoryRepository>()),
  );
  locator.registerFactory(
    () => CategoryByIdBloc(locator<ICategoryRepository>()),
  );

  // 🔹 Audio Podcast Bloc
  locator.registerFactory(
    () => AudioPodcastBloc(locator<IAudioPodcastRepository>()),
  );
}
