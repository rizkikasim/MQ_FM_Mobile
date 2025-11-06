import 'dart:io';
import 'package:dio/dio.dart';
import 'package:mq_apps/domain/models/dtos/auth/admin/update_admin_auth_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'admin_update_auth_api_service.g.dart';

@RestApi()
abstract class AdminUpdateAuthApiService {
  factory AdminUpdateAuthApiService(Dio dio, {String? baseUrl}) =
      _AdminUpdateAuthApiService;

  /// POST: /v1/auth/admin/update
  @MultiPart()
  @POST('/auth/admin/update')
  Future<HttpResponse<UpdateAdminAuthDto>> updateAdminProfile({
    @Part(name: 'username') String? username,
    @Part(name: 'email') String? email,
    @Part(name: 'password') String? password,
    @Part(name: 'confirm_password') String? confirmPassword,
    @Part(name: 'phone') String? phone,
    @Part(name: 'file') File? file,
  });
}
