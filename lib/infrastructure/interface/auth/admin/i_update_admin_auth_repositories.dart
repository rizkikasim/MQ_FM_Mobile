import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/update_admin_auth.dart';

abstract class IUpdateAdminAuthRepository {
  Future<Either<Failure, UpdateAdminAuth>> updateAdminProfile({
    String? username,
    String? email,
    String? phone,
    String? password,
    String? confirmPassword,
    File? profileImage,
  });
}
