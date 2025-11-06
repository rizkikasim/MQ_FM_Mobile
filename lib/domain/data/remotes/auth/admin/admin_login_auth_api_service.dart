import 'package:dio/dio.dart';
import 'package:mq_apps/domain/models/dtos/auth/admin/login_admin_auth_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'admin_login_auth_api_service.g.dart';

@RestApi()
abstract class AdminLoginAuthApiService {
  factory AdminLoginAuthApiService(Dio dio, {String? baseUrl}) =
      _AdminLoginAuthApiService;

  /// POST: /v1/auth/admin/login
  @POST('/auth/admin/login')
  Future<HttpResponse<LoginAdminAuthDto>> adminLogin(
    @Body() Map<String, dynamic> body,
  );
}
