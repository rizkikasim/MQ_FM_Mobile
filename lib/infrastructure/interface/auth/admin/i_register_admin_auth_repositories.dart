import 'package:dartz/dartz.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/register_admin_auth.dart';

abstract class IRegisterAdminAuthRepository {
  Future<Either<Failure, RegisterAdminAuth>> registerAdmin({
    required String username,
    required String email,
    required String password,
  });
}
