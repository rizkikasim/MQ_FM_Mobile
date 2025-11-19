import 'package:dartz/dartz.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/category.dart';

abstract class ICategoryRepository {
  /// 🔹 Ambil semua kategori podcast user
  Future<Either<Failure, UserCategory>> getAllCategories();

  /// 🔹 Ambil detail kategori berdasarkan ID
  Future<Either<Failure, UserCategory>> getCategoryDetail(int id);
}
