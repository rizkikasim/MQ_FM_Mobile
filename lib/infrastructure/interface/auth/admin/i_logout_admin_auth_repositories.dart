import 'package:dartz/dartz.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/logout_admin_auth.dart';

abstract class ILogoutAdminAuthRepository {
  Future<Either<Failure, LogoutAdminAuth>> logoutAdmin({
    required String token,
  });
}
