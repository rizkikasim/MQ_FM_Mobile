import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/depedencies.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/domain/data/remotes/podcast/category/admin/create_admin_category_api_service.dart';
import 'package:mq_apps/domain/models/request/podcast/category/admin/create_admin_category_request.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/create_admin_categories.dart';
import 'package:mq_apps/infrastructure/interface/podcast/category/i_create_category_admin_repositories.dart';

@LazySingleton(as: ICreateCategoryAdminRepository)
class CreateCategoryAdminRepository implements ICreateCategoryAdminRepository {
  final CreateAdminCategoryApiService apiService =
      getIt<CreateAdminCategoryApiService>();

  @override
  Future<Either<Failure, CreateAdminCategories>> createCategory({
    required String name,
    File? imageFile,
  }) async {
    try {
      final request = CreateAdminCategoryRequest(name: name);

      final response = await apiService.createCategory(
        name: request.name,
        file: imageFile,
      );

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
