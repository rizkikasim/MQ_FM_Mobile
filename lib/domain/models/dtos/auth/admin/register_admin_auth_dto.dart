import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/register_admin_auth.dart';

part 'register_admin_auth_dto.freezed.dart';
part 'register_admin_auth_dto.g.dart';

@freezed
class RegisterAdminAuthDto with _$RegisterAdminAuthDto {
  const RegisterAdminAuthDto._();

  const factory RegisterAdminAuthDto({
    String? message,
    String? username,
    String? email,
    String? token,
  }) = _RegisterAdminAuthDto;

  /// Mapping dari domain entity ke DTO
  factory RegisterAdminAuthDto.fromDomain(RegisterAdminAuth auth) =>
      RegisterAdminAuthDto(
        message: auth.message,
        username: auth.username,
        email: auth.email,
        token: auth.token,
      );

  /// Mapping dari DTO ke domain entity
  RegisterAdminAuth toDomain() => RegisterAdminAuth(
        message: message,
        username: username,
        email: email,
        token: token,
      );

  /// Parsing dari JSON API ke DTO
  factory RegisterAdminAuthDto.fromJson(Map<String, dynamic> json) =>
      _$RegisterAdminAuthDtoFromJson(json);

  /// Parsing langsung JSON ke domain entity
  static RegisterAdminAuth fromJsonData(Map<String, dynamic> json) =>
      RegisterAdminAuthDto.fromJson(json).toDomain();
}
