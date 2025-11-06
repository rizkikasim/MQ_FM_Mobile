import 'package:dio/dio.dart';
import 'package:mq_apps/domain/models/dtos/auth/admin/me_admin_auth_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'admin_me_auth_api_service.g.dart';

@RestApi()
abstract class AdminMeAuthApiService {
  factory AdminMeAuthApiService(Dio dio, {String? baseUrl}) =
      _AdminMeAuthApiService;

  @GET('/auth/admin/me')
  Future<HttpResponse<MeAdminAuthDto>> getAdminProfile();
}
