import 'package:dartz/dartz.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/auth/user/auth.dart';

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
}
