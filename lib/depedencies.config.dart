// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mq_apps/application/auth/admin/admin_auth_bloc/me_admin_auth_bloc.dart'
    as _i166;
import 'package:mq_apps/application/auth/admin/login_admin_auth_bloc/login_admin_auth_bloc.dart'
    as _i806;
import 'package:mq_apps/application/auth/admin/logout_admin_auth.bloc/logout_admin_auth_bloc.dart'
    as _i211;
import 'package:mq_apps/application/auth/admin/register_admin_auth_bloc/register_admin_auth_bloc.dart'
    as _i774;
import 'package:mq_apps/application/auth/admin/update_admin_auth_bloc/update_admin_auth_bloc.dart'
    as _i429;
import 'package:mq_apps/application/auth/user/auth_bloc/auth_bloc.dart'
    as _i765;
import 'package:mq_apps/application/auth/user/login_auth_bloc/login_auth_bloc.dart'
    as _i196;
import 'package:mq_apps/application/auth/user/logout_auth_bloc/logout_auth_bloc.dart'
    as _i1050;
import 'package:mq_apps/application/auth/user/register_auth_bloc/register_auth_bloc.dart'
    as _i270;
import 'package:mq_apps/application/auth/user/update_auth_bloc/update_auth_bloc.dart'
    as _i170;
import 'package:mq_apps/application/podcast/audio/audio_podcast_bloc/audio_podcast_bloc.dart'
    as _i624;
import 'package:mq_apps/application/podcast/audio/audio_podcast_by_id_bloc/audio_podcast_by_id_bloc.dart'
    as _i500;
import 'package:mq_apps/application/podcast/category/category_bloc/category_bloc.dart'
    as _i816;
import 'package:mq_apps/application/podcast/category/category_by_id_bloc/category_by_id_bloc.dart'
    as _i1072;
import 'package:mq_apps/application/prayer/prayer_bloc/prayer_bloc.dart'
    as _i568;
import 'package:mq_apps/domain/repository/auth/admin/login_admin_auth_repositories.dart'
    as _i468;
import 'package:mq_apps/domain/repository/auth/admin/logout_admin_admin_repositories.dart'
    as _i1071;
import 'package:mq_apps/domain/repository/auth/admin/me_admin_auth_repositories.dart'
    as _i629;
import 'package:mq_apps/domain/repository/auth/admin/register_admin_auth_repositories.dart'
    as _i313;
import 'package:mq_apps/domain/repository/auth/admin/update_admin_auth_repositories.dart'
    as _i749;
import 'package:mq_apps/domain/repository/auth/user/auth_repositories.dart'
    as _i891;
import 'package:mq_apps/domain/repository/podcast/audio/audio_podcast_repository.dart'
    as _i401;
import 'package:mq_apps/domain/repository/podcast/category/category_repository.dart'
    as _i558;
import 'package:mq_apps/domain/repository/prayer/prayer_repositories.dart'
    as _i120;
import 'package:mq_apps/infrastructure/interface/auth/admin/i_login_admin_auth_repositories.dart'
    as _i155;
import 'package:mq_apps/infrastructure/interface/auth/admin/i_logout_admin_auth_repositories.dart'
    as _i697;
import 'package:mq_apps/infrastructure/interface/auth/admin/i_me_admin_auth_repositories.dart'
    as _i600;
import 'package:mq_apps/infrastructure/interface/auth/admin/i_register_admin_auth_repositories.dart'
    as _i711;
import 'package:mq_apps/infrastructure/interface/auth/admin/i_update_admin_auth_repositories.dart'
    as _i148;
import 'package:mq_apps/infrastructure/interface/auth/user/i_auth.dart' as _i47;
import 'package:mq_apps/infrastructure/interface/podcast/audio/i_audio_podcast.dart'
    as _i750;
import 'package:mq_apps/infrastructure/interface/podcast/category/i_category_repository.dart'
    as _i161;
import 'package:mq_apps/infrastructure/interface/prayer/i_prayer_repositories.dart'
    as _i234;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.lazySingleton<_i47.IAuthRepository>(() => _i891.AuthRepository());
    gh.lazySingleton<_i161.ICategoryRepository>(
        () => _i558.CategoryRepository());
    gh.lazySingleton<_i148.IUpdateAdminAuthRepository>(
        () => _i749.UpdateAdminAuthRepository());
    gh.factory<_i816.CategoryBloc>(
        () => _i816.CategoryBloc(gh<_i161.ICategoryRepository>()));
    gh.factory<_i1072.CategoryByIdBloc>(
        () => _i1072.CategoryByIdBloc(gh<_i161.ICategoryRepository>()));
    gh.lazySingleton<_i697.ILogoutAdminAuthRepository>(
        () => _i1071.LogoutAdminAuthRepository());
    gh.lazySingleton<_i234.IPrayerRepository>(() => _i120.PrayerRepository());
    gh.lazySingleton<_i750.IAudioPodcastRepository>(
        () => _i401.AudioPodcastRepository());
    gh.factory<_i429.UpdateAdminAuthBloc>(() =>
        _i429.UpdateAdminAuthBloc(gh<_i148.IUpdateAdminAuthRepository>()));
    gh.lazySingleton<_i711.IRegisterAdminAuthRepository>(
        () => _i313.RegisterAdminAuthRepository());
    gh.lazySingleton<_i155.ILoginAdminAuthRepository>(
        () => _i468.LoginAdminAuthRepository());
    gh.lazySingleton<_i600.IMeAdminAuthRepository>(
        () => _i629.MeAdminAuthRepository());
    gh.factory<_i624.AudioPodcastBloc>(
        () => _i624.AudioPodcastBloc(gh<_i750.IAudioPodcastRepository>()));
    gh.factory<_i500.AudioPodcastByIdBloc>(
        () => _i500.AudioPodcastByIdBloc(gh<_i750.IAudioPodcastRepository>()));
    gh.factory<_i568.PrayerBloc>(
        () => _i568.PrayerBloc(gh<_i234.IPrayerRepository>()));
    gh.factory<_i806.LoginAdminAuthBloc>(
        () => _i806.LoginAdminAuthBloc(gh<_i155.ILoginAdminAuthRepository>()));
    gh.factory<_i166.MeAdminAuthBloc>(
        () => _i166.MeAdminAuthBloc(gh<_i600.IMeAdminAuthRepository>()));
    gh.factory<_i765.AuthBloc>(
        () => _i765.AuthBloc(gh<_i47.IAuthRepository>()));
    gh.factory<_i196.LoginAuthBloc>(
        () => _i196.LoginAuthBloc(gh<_i47.IAuthRepository>()));
    gh.factory<_i1050.LogoutAuthBloc>(
        () => _i1050.LogoutAuthBloc(gh<_i47.IAuthRepository>()));
    gh.factory<_i270.RegisterAuthBloc>(
        () => _i270.RegisterAuthBloc(gh<_i47.IAuthRepository>()));
    gh.factory<_i170.UpdateAuthBloc>(
        () => _i170.UpdateAuthBloc(gh<_i47.IAuthRepository>()));
    gh.factory<_i211.LogoutAdminAuthBloc>(() =>
        _i211.LogoutAdminAuthBloc(gh<_i697.ILogoutAdminAuthRepository>()));
    gh.factory<_i774.RegisterAdminAuthBloc>(() =>
        _i774.RegisterAdminAuthBloc(gh<_i711.IRegisterAdminAuthRepository>()));
    return this;
  }
}
