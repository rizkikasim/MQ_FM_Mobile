import 'package:dartz/dartz.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/me_admin_auth.dart';

abstract class IMeAdminAuthRepository {
  Future<Either<Failure, MeAdminAuth>> getAdminProfile();
}
