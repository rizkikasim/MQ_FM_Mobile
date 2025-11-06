import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/depedencies.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/domain/data/remotes/auth/admin/admin_register_auth_api_service.dart';
import 'package:mq_apps/domain/models/dtos/auth/admin/register_admin_auth_dto.dart';
import 'package:mq_apps/domain/models/request/auth/admin/register_admin_auth_request.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/register_admin_auth.dart';
import 'package:mq_apps/infrastructure/interface/auth/admin/i_register_admin_auth_repositories.dart';


@LazySingleton(as: IRegisterAdminAuthRepository)
class RegisterAdminAuthRepository implements IRegisterAdminAuthRepository {
  final AdminRegisterAuthApiService apiService = getIt<AdminRegisterAuthApiService>();

  @override
  Future<Either<Failure, RegisterAdminAuth>> registerAdmin({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      final request = RegisterAdminAuthRequest(
        username: username,
        email: email,
        password: password,
      );

      final response = await apiService.adminRegister(request.toBody());

      final body = response.data;
      if (body == null) {
        throw GeneralException(message: 'Invalid response from API');
      }

      final register = body.toDomain();
      return Right(register);
    } on GeneralException catch (e) {
      return Left(GeneralFailure(message: e.message));
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }
}
