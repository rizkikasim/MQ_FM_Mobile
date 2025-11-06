import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/create_admin_categories.dart';

abstract class ICreateCategoryAdminRepository {
  Future<Either<Failure, CreateAdminCategories>> createCategory({
    required String name,
    File? imageFile,
  });
}
