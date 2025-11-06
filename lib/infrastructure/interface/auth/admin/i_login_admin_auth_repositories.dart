import 'package:dartz/dartz.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/login_admin_auth.dart';

abstract class ILoginAdminAuthRepository {
  Future<Either<Failure, LoginAdminAuth>> loginAdmin({
    required String email,
    required String password,
  });
}
