import 'package:dartz/dartz.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/admin_categories.dart';

abstract class ICategoryAdminRepository {
  Future<Either<Failure, AdminCategories>> getAllCategories();
}
