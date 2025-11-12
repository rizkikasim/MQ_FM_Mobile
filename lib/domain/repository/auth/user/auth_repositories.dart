import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/depedencies.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/domain/data/remotes/auth/user/auth_api_service.dart';
import 'package:mq_apps/domain/models/request/auth/user/auth_request.dart';
import 'package:mq_apps/infrastructure/entities/auth/user/auth.dart';
import 'package:mq_apps/infrastructure/interface/auth/user/i_auth.dart';

@LazySingleton(as: IAuthRepository)
class AuthRepository implements IAuthRepository {
  final AuthApiService apiService = getIt<AuthApiService>();

  @override
  Future<Either<Failure, UserAuth>> register({
    required String email,
    required String username,
    required String phone,
    required String password,
  }) async {
    try {
      final request = AuthRequest(
        email: email,
        username: username,
        phone: phone,
        password: password,
      );

      final response = await apiService.userRegister(request.toBody());
      final dto = response.data;

      if (dto == null) throw GeneralException(message: 'Invalid response from API');

      final entity = dto.toDomain(); // DTO → Entity
      return Right(entity);
    } on DioException catch (e) {
      return Left(ServerFailure(
        message: e.message ?? 'Server error',
        errorCode: e.response?.statusCode ?? 500,
      ));
    } on GeneralException catch (e) {
      return Left(GeneralFailure(message: e.message));
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserAuth>> login({
    required String identifier,
    required String password,
  }) async {
    try {
      final request = AuthRequest(
        identifier: identifier,
        password: password,
      );

      final response = await apiService.userLogin(request.toBody());
      final dto = response.data;

      if (dto == null) throw GeneralException(message: 'Invalid response from API');

      final entity = dto.toDomain(); // DTO → Entity
      return Right(entity);
    } on DioException catch (e) {
      return Left(ServerFailure(
        message: e.message ?? 'Server error',
        errorCode: e.response?.statusCode ?? 500,
      ));
    } on GeneralException catch (e) {
      return Left(GeneralFailure(message: e.message));
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }
}
