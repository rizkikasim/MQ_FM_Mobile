import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/auth/user/auth.dart';
import 'package:mq_apps/domain/core/entities/logout_response.dart';

abstract class IAuthRepository {
  Future<Either<Failure, UserAuth>> register({
    required String email,
    required String username,
    required String phone,
    required String password,
  });

  Future<Either<Failure, UserAuth>> login({
    required String identifier,
    required String password,
  });

  Future<Either<Failure, LogoutResponse>> logout();

Future<Either<Failure, UserAuth>> updateUser(FormData body);

  Future<Either<Failure, UserAuth>> me();
}
