import 'package:dio/dio.dart';
import 'package:mq_apps/domain/models/dtos/podcast/category/admin/admin_category_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'admin_category_api_service.g.dart';

@RestApi()
abstract class AdminCategoryApiService {
  factory AdminCategoryApiService(Dio dio, {String? baseUrl}) =
      _AdminCategoryApiService;


  @GET('/admin/category/list')
  Future<HttpResponse<AdminCategoryDto>> getAllCategories();
}
