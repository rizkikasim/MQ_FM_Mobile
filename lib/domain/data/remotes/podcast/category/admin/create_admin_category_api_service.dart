import 'dart:io';
import 'package:dio/dio.dart';
import 'package:mq_apps/domain/models/dtos/podcast/category/admin/create_admin_category_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'create_admin_category_api_service.g.dart';

@RestApi()
abstract class CreateAdminCategoryApiService {
  factory CreateAdminCategoryApiService(Dio dio, {String? baseUrl}) =
      _CreateAdminCategoryApiService;


  @MultiPart()
  @POST('/admin/category/create')
  Future<HttpResponse<CreateAdminCategoryDto>> createCategory({
    @Part(name: 'name') required String name,
    @Part(name: 'file') File? file,
  });
}
