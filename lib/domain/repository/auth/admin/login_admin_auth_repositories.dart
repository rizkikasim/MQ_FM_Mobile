import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/depedencies.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/domain/data/remotes/auth/admin/admin_login_auth_api_service.dart';
import 'package:mq_apps/domain/models/request/auth/admin/login_admin_auth_request.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/login_admin_auth.dart';
import 'package:mq_apps/infrastructure/interface/auth/admin/i_login_admin_auth_repositories.dart';

@LazySingleton(as: ILoginAdminAuthRepository)
class LoginAdminAuthRepository implements ILoginAdminAuthRepository {
  final AdminLoginAuthApiService apiService = getIt<AdminLoginAuthApiService>();

  @override
  Future<Either<Failure, LoginAdminAuth>> loginAdmin({
    required String email,
    required String password,
  }) async {
    try {
      final request = LoginAdminAuthRequest(email: email, password: password);
      final response = await apiService.adminLogin(request.toBody());

      final dto = response.data; // ✅ langsung DTO
      if (dto == null) {
        throw GeneralException(message: 'Invalid response from API');
      }

      final entity = dto.toDomain(); // ✅ convert ke entity
      return Right(entity);
    } on GeneralException catch (e) {
      return Left(GeneralFailure(message: e.message));
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }
}
