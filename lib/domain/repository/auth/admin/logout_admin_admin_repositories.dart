import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/depedencies.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/domain/data/remotes/auth/admin/admin_logout_auth_api_service.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/logout_admin_auth.dart';
import 'package:mq_apps/infrastructure/interface/auth/admin/i_logout_admin_auth_repositories.dart';

@LazySingleton(as: ILogoutAdminAuthRepository)
class LogoutAdminAuthRepository implements ILogoutAdminAuthRepository {
  final AdminLogoutAuthApiService apiService = getIt<AdminLogoutAuthApiService>();

  @override
  Future<Either<Failure, LogoutAdminAuth>> logoutAdmin({
    required String token,
  }) async {
    try {
      final response = await apiService.adminLogout('Bearer $token');
      final dto = response.data; // ✅ DTO hasil dari Retrofit
      if (dto == null) {
        throw GeneralException(message: 'Invalid response from API');
      }

      final entity = dto.toDomain(); // ✅ convert DTO -> entity
      return Right(entity);
    } on GeneralException catch (e) {
      return Left(GeneralFailure(message: e.message));
    } on DioException catch (e) {
      final message = e.response?.data?['message']?.toString() ??
          e.message ??
          'Terjadi kesalahan jaringan';
      return Left(GeneralFailure(message: message));
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }
}
