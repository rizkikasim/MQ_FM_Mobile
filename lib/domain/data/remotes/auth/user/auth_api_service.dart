import 'package:dio/dio.dart';
import 'package:mq_apps/domain/models/dtos/auth/user/auth_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_api_service.g.dart';

@RestApi()
abstract class AuthApiService {
  factory AuthApiService(Dio dio, {String? baseUrl}) = _AuthApiService;

  @POST('/auth/user/register')
  Future<UserAuthDto> userRegister(@Body() Map<String, dynamic> body);

  @POST('/auth/user/login')
  Future<UserAuthDto> userLogin(@Body() Map<String, dynamic> body);

  @POST('/auth/user/logout')
  Future<LogoutResponseDto> userLogout();

  // 🔥🔥🔥 UPDATE PROFILE DENGAN MULTIPART
  @MultiPart()
  @POST('/auth/user/update')
  Future<UserAuthDto> userUpdate(@Body() FormData body);

  @GET('/auth/user/me')
  Future<UserAuthDto> userMe();
}
