import 'package:dio/dio.dart';
import 'package:mq_apps/domain/models/dtos/auth/admin/register_admin_auth_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'admin_register_auth_api_service.g.dart';

@RestApi()
abstract class AdminRegisterAuthApiService {
  factory AdminRegisterAuthApiService(Dio dio, {String? baseUrl}) =
      _AdminRegisterAuthApiService;

  /// POST: /v1/auth/admin/register
  @POST('/auth/admin/register')
  Future<HttpResponse<RegisterAdminAuthDto>> adminRegister(
    @Body() Map<String, dynamic> body,
  );
}
