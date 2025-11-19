import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/depedencies.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/domain/data/remotes/podcast/category/user/category_api_service.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/category.dart';
import 'package:mq_apps/infrastructure/interface/podcast/category/i_category_repository.dart';

@LazySingleton(as: ICategoryRepository)
class CategoryRepository implements ICategoryRepository {
  final CategoryApiService apiService = getIt<CategoryApiService>();

  @override
  Future<Either<Failure, UserCategory>> getAllCategories() async {
    try {
      final dto = await apiService.getAllCategories();
      return Right(dto.toDomain());
    } on DioException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        errorCode: e.response?.statusCode ?? 500,
      ));
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserCategory>> getCategoryDetail(int id) async {
    try {
      final dto = await apiService.getCategoryDetail(id);
      return Right(dto.toDomain());
    } on DioException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        errorCode: e.response?.statusCode ?? 500,
      ));
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }
}
