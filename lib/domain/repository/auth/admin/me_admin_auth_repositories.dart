import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/depedencies.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/domain/core/constant/preference_constants.dart';
import 'package:mq_apps/domain/core/helper/preference_helper.dart';
import 'package:mq_apps/domain/data/remotes/auth/admin/admin_me_auth_api_service.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/me_admin_auth.dart';
import 'package:mq_apps/infrastructure/interface/auth/admin/i_me_admin_auth_repositories.dart';
import 'package:mq_apps/presentation/routes/app_router.dart';
import 'package:mq_apps/presentation/routes/app_router_path.dart';

@LazySingleton(as: IMeAdminAuthRepository)
class MeAdminAuthRepository implements IMeAdminAuthRepository {
  final AdminMeAuthApiService apiService = getIt<AdminMeAuthApiService>();

  @override
  Future<Either<Failure, MeAdminAuth>> getAdminProfile() async {
    try {
      final response = await apiService.getAdminProfile();
      final dto = response.data;
      if (dto == null) {
        throw GeneralException(message: 'Invalid response from API');
      }

      final entity = dto.toDomain();
      return Right(entity);
    } on DioException catch (e) {
      final message = e.response?.data?['message']?.toString() ?? 'Server error';
      final code = e.response?.statusCode ?? 500;

      if (code == 401 || message.contains('token tidak valid')) {
        await removePreference(key: PreferenceConstants.accessToken);

        final appRouter = getIt<AppRouter>();
        appRouter.router.go(RoutePaths.login);
      }

      return Left(ServerFailure(message: message, errorCode: code));
    } on GeneralException catch (e) {
      return Left(GeneralFailure(message: e.message));
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }
}
