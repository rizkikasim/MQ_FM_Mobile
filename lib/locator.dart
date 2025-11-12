import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

// 🧱 Admin Auth Blocs
import 'package:mq_apps/application/auth/admin/admin_auth_bloc/me_admin_auth_bloc.dart';
import 'package:mq_apps/application/auth/admin/login_admin_auth_bloc/login_admin_auth_bloc.dart';
import 'package:mq_apps/application/auth/admin/logout_admin_auth.bloc/logout_admin_auth_bloc.dart';
import 'package:mq_apps/application/auth/admin/update_admin_auth_bloc/update_admin_auth_bloc.dart';
import 'package:mq_apps/application/auth/admin/register_admin_auth_bloc/register_admin_auth_bloc.dart';

// 🧱 User Auth Blocs
import 'package:mq_apps/application/auth/user/register_auth_bloc/register_auth_bloc.dart';
import 'package:mq_apps/application/auth/user/login_auth_bloc/login_auth_bloc.dart';

// 🧩 Category Blocs
import 'package:mq_apps/application/podcast/category/create_admin_category_bloc/create_admin_category_bloc.dart';
import 'package:mq_apps/application/podcast/category/admin_category_bloc/admin_category_bloc.dart';

// 🌐 API Services
import 'package:mq_apps/domain/data/remotes/auth/admin/admin_login_auth_api_service.dart';
import 'package:mq_apps/domain/data/remotes/auth/admin/admin_register_auth_api_service.dart';
import 'package:mq_apps/domain/data/remotes/auth/admin/admin_me_auth_api_service.dart';
import 'package:mq_apps/domain/data/remotes/auth/admin/admin_update_auth_api_service.dart';
import 'package:mq_apps/domain/data/remotes/auth/admin/admin_logout_auth_api_service.dart';

// 🌐 User API Service
import 'package:mq_apps/domain/data/remotes/auth/user/auth_api_service.dart';

import 'package:mq_apps/domain/data/remotes/prayer/prayer_api_service.dart';
import 'package:mq_apps/domain/data/remotes/podcast/category/admin/create_admin_category_api_service.dart';
import 'package:mq_apps/domain/data/remotes/podcast/category/admin/admin_category_api_service.dart';

// 🧭 Repositories
import 'package:mq_apps/domain/repository/auth/admin/login_admin_auth_repositories.dart';
import 'package:mq_apps/domain/repository/auth/admin/logout_admin_admin_repositories.dart';
import 'package:mq_apps/domain/repository/auth/admin/register_admin_auth_repositories.dart';
import 'package:mq_apps/domain/repository/auth/admin/me_admin_auth_repositories.dart';
import 'package:mq_apps/domain/repository/auth/admin/update_admin_auth_repositories.dart';

// 🧭 Unified User Repository
import 'package:mq_apps/domain/repository/auth/user/auth_repositories.dart';

import 'package:mq_apps/domain/repository/podcast/category/create_category_admin_repositories.dart';
import 'package:mq_apps/domain/repository/podcast/category/category_admin_repositories.dart';

// 🧩 Interfaces
import 'package:mq_apps/infrastructure/interface/auth/admin/i_login_admin_auth_repositories.dart';
import 'package:mq_apps/infrastructure/interface/auth/admin/i_register_admin_auth_repositories.dart';
import 'package:mq_apps/infrastructure/interface/auth/admin/i_me_admin_auth_repositories.dart';
import 'package:mq_apps/infrastructure/interface/auth/admin/i_update_admin_auth_repositories.dart';
import 'package:mq_apps/infrastructure/interface/auth/admin/i_logout_admin_auth_repositories.dart';

// 🧩 Unified User Interface
import 'package:mq_apps/infrastructure/interface/auth/user/i_auth.dart';

import 'package:mq_apps/infrastructure/interface/podcast/category/i_create_category_admin_repositories.dart';
import 'package:mq_apps/infrastructure/interface/podcast/category/i_category_admin_repositories.dart';

// ⚙️ Core
import 'package:mq_apps/infrastructure/core/network/api_service.dart';
import 'package:mq_apps/presentation/routes/app_router.dart';

final locator = GetIt.instance;

Future<void> initializeDependencies() async {
  final apiService = ApiService();

  // 🔹 Register Dio Clients
  locator.registerLazySingleton<Dio>(() => apiService.dioUnauthorizedClient);
  locator.registerLazySingleton<Dio>(
    () => apiService.dioAuthorizedClient,
    instanceName: 'AuthorizedClient',
  );

  locator.registerLazySingleton(() => AppRouter());

  // 🔹 Admin API Services
  locator.registerLazySingleton<AdminLoginAuthApiService>(
    () => AdminLoginAuthApiService(
      locator.get<Dio>(instanceName: 'AuthorizedClient'),
    ),
  );
  locator.registerLazySingleton<AdminRegisterAuthApiService>(
    () => AdminRegisterAuthApiService(
      locator.get<Dio>(instanceName: 'AuthorizedClient'),
    ),
  );
  locator.registerLazySingleton<AdminMeAuthApiService>(
    () => AdminMeAuthApiService(
      locator.get<Dio>(instanceName: 'AuthorizedClient'),
    ),
  );
  locator.registerLazySingleton<AdminUpdateAuthApiService>(
    () => AdminUpdateAuthApiService(
      locator.get<Dio>(instanceName: 'AuthorizedClient'),
    ),
  );
  locator.registerLazySingleton<AdminLogoutAuthApiService>(
    () => AdminLogoutAuthApiService(
      locator.get<Dio>(instanceName: 'AuthorizedClient'),
    ),
  );

  // 🔹 Other API Services
  locator.registerLazySingleton<PrayerApiService>(
    () => PrayerApiService(
      locator.get<Dio>(instanceName: 'AuthorizedClient'),
    ),
  );
  locator.registerLazySingleton<CreateAdminCategoryApiService>(
    () => CreateAdminCategoryApiService(
      locator.get<Dio>(instanceName: 'AuthorizedClient'),
    ),
  );
  locator.registerLazySingleton<AdminCategoryApiService>(
    () => AdminCategoryApiService(
      locator.get<Dio>(instanceName: 'AuthorizedClient'),
    ),
  );

  // ✅ Unified User Auth API Service
  locator.registerLazySingleton<AuthApiService>(
    () => AuthApiService(
      locator.get<Dio>(instanceName: 'AuthorizedClient'),
    ),
  );

  // 🔹 Admin Repositories + Blocs
  locator.registerLazySingleton<ILoginAdminAuthRepository>(
    () => LoginAdminAuthRepository(),
  );
  locator.registerFactory(
    () => LoginAdminAuthBloc(locator<ILoginAdminAuthRepository>()),
  );

  locator.registerLazySingleton<IRegisterAdminAuthRepository>(
    () => RegisterAdminAuthRepository(),
  );
  locator.registerFactory(
    () => RegisterAdminAuthBloc(locator<IRegisterAdminAuthRepository>()),
  );

  locator.registerLazySingleton<IMeAdminAuthRepository>(
    () => MeAdminAuthRepository(),
  );
  locator.registerFactory(
    () => MeAdminAuthBloc(locator<IMeAdminAuthRepository>()),
  );

  locator.registerLazySingleton<IUpdateAdminAuthRepository>(
    () => UpdateAdminAuthRepository(),
  );
  locator.registerFactory(
    () => UpdateAdminAuthBloc(locator<IUpdateAdminAuthRepository>()),
  );

  locator.registerLazySingleton<ILogoutAdminAuthRepository>(
    () => LogoutAdminAuthRepository(),
  );
  locator.registerFactory(
    () => LogoutAdminAuthBloc(locator<ILogoutAdminAuthRepository>()),
  );

  // ✅ Category Repositories & Blocs
  locator.registerLazySingleton<ICreateCategoryAdminRepository>(
    () => CreateCategoryAdminRepository(),
  );
  locator.registerFactory(
    () => CreateAdminCategoryBloc(locator<ICreateCategoryAdminRepository>()),
  );

  locator.registerLazySingleton<ICategoryAdminRepository>(
    () => CategoryAdminRepository(),
  );
  locator.registerFactory(
    () => AdminCategoryBloc(locator<ICategoryAdminRepository>()),
  );

  // 🧱 Unified User Auth Repository + Blocs
  locator.registerLazySingleton<IAuthRepository>(
    () => AuthRepository(),
  );

  locator.registerFactory(
    () => RegisterAuthBloc(locator<IAuthRepository>()),
  );
  locator.registerFactory(
    () => LoginAuthBloc(locator<IAuthRepository>()),
  );
}
