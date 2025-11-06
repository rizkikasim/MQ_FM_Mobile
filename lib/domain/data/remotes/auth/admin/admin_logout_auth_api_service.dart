import 'package:dio/dio.dart';
import 'package:mq_apps/domain/models/dtos/auth/admin/logout_admin_auth_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'admin_logout_auth_api_service.g.dart';

@RestApi()
abstract class AdminLogoutAuthApiService {
  factory AdminLogoutAuthApiService(Dio dio, {String? baseUrl}) =
      _AdminLogoutAuthApiService;

  /// POST: /v1/auth/admin/logout
  @POST('/auth/admin/logout')
  Future<HttpResponse<LogoutAdminAuthDto>> adminLogout(
    @Header('Authorization') String token,
  );
}
