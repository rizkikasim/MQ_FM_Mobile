import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/depedencies.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/domain/data/remotes/auth/admin/admin_update_auth_api_service.dart';
import 'package:mq_apps/domain/models/dtos/auth/admin/update_admin_auth_dto.dart';
import 'package:mq_apps/domain/models/request/auth/admin/update_admin_auth_request.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/update_admin_auth.dart';
import 'package:mq_apps/infrastructure/interface/auth/admin/i_update_admin_auth_repositories.dart';

@LazySingleton(as: IUpdateAdminAuthRepository)
class UpdateAdminAuthRepository implements IUpdateAdminAuthRepository {
  final AdminUpdateAuthApiService apiService = getIt<AdminUpdateAuthApiService>();

  @override
  Future<Either<Failure, UpdateAdminAuth>> updateAdminProfile({
    String? username,
    String? email,
    String? phone,
    String? password,
    String? confirmPassword,
    File? profileImage,
  }) async {
    try {
      final request = UpdateAdminAuthRequest(
        username: username,
        email: email,
        phone: phone,
        password: password,
        confirmPassword: confirmPassword,
      );

      final response = await apiService.updateAdminProfile(
        username: request.username,
        email: request.email,
        phone: request.phone,
        password: request.password,
        confirmPassword: request.confirmPassword,
        file: profileImage,
      );

      final dto = response.data;
      if (dto == null) {
        throw GeneralException(message: 'Invalid response from API');
      }

      final entity = dto.toDomain();
      return Right(entity);
    } on DioException catch (e) {
      final message = e.response?.data?['message']?.toString() ??
          e.message ??
          'Gagal menghubungi server';
      return Left(GeneralFailure(message: message));
    } on GeneralException catch (e) {
      return Left(GeneralFailure(message: e.message));
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }
}
