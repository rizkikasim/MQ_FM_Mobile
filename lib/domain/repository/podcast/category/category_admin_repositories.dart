import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/depedencies.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/domain/data/remotes/podcast/category/admin/admin_category_api_service.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/admin_categories.dart';
import 'package:mq_apps/infrastructure/interface/podcast/category/i_category_admin_repositories.dart';

@LazySingleton(as: ICategoryAdminRepository)
class CategoryAdminRepository implements ICategoryAdminRepository {
  final AdminCategoryApiService apiService = getIt<AdminCategoryApiService>();

  @override
  Future<Either<Failure, AdminCategories>> getAllCategories() async {
    try {
      final response = await apiService.getAllCategories();

      final dto = response.data;
      if (dto == null) {
        throw GeneralException(message: 'Invalid response from API');
      }

      final entity = dto.toDomain();
      return Right(entity);
    } on DioException catch (e) {
      final message = e.response?.data?['message']?.toString() ??
          e.message ??
          'Gagal menghubungi server';
      return Left(GeneralFailure(message: message));
    } on GeneralException catch (e) {
      return Left(GeneralFailure(message: e.message));
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }
}
