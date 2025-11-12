import 'package:dio/dio.dart';
import 'package:mq_apps/domain/models/dtos/auth/user/auth_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_api_service.g.dart';

@RestApi()
abstract class AuthApiService {
  factory AuthApiService(Dio dio, {String? baseUrl}) = _AuthApiService;

  /// 🔹 Register user
  @POST('/auth/user/register')
  Future<HttpResponse<UserAuthDto>> userRegister(
    @Body() Map<String, dynamic> body,
  );

  /// 🔹 Login user
  @POST('/auth/user/login')
  Future<HttpResponse<UserAuthDto>> userLogin(
    @Body() Map<String, dynamic> body,
  );
}
