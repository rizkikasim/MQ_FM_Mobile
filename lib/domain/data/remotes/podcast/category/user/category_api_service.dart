import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:mq_apps/domain/models/dtos/podcast/category/user/category_dto.dart';

part 'category_api_service.g.dart';

@RestApi()
abstract class CategoryApiService {
  factory CategoryApiService(Dio dio, {String? baseUrl}) = _CategoryApiService;

  /// 🔹 Ambil semua kategori podcast user
  @GET('/podcast/user/categories/all')
  Future<UserCategoryDto> getAllCategories();

  /// 🔹 Ambil detail kategori berdasarkan ID
  @GET('/podcast/user/categories/detail')
  Future<UserCategoryDto> getCategoryDetail(
    @Query('id') int id,
  );
}
