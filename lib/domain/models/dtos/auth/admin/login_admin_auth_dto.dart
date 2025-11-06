import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/login_admin_auth.dart';

part 'login_admin_auth_dto.freezed.dart';
part 'login_admin_auth_dto.g.dart';

@freezed
class LoginAdminAuthDto with _$LoginAdminAuthDto {
  const LoginAdminAuthDto._();

  const factory LoginAdminAuthDto({
    String? message,
    String? username,
    String? email,
    String? token,
  }) = _LoginAdminAuthDto;

  /// Mapping dari domain entity ke DTO
  factory LoginAdminAuthDto.fromDomain(LoginAdminAuth auth) =>
      LoginAdminAuthDto(
        message: auth.message,
        username: auth.username,
        email: auth.email,
        token: auth.token,
      );

  /// Mapping dari DTO ke domain entity
  LoginAdminAuth toDomain() => LoginAdminAuth(
        message: message,
        username: username,
        email: email,
        token: token,
      );

  /// Parsing dari JSON API ke DTO
  factory LoginAdminAuthDto.fromJson(Map<String, dynamic> json) =>
      _$LoginAdminAuthDtoFromJson(json);

  /// Parsing langsung JSON ke domain entity
  static LoginAdminAuth fromJsonData(Map<String, dynamic> json) =>
      LoginAdminAuthDto.fromJson(json).toDomain();
}
