import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/logout_admin_auth.dart';

part 'logout_admin_auth_dto.freezed.dart';
part 'logout_admin_auth_dto.g.dart';

@freezed
class LogoutAdminAuthDto with _$LogoutAdminAuthDto {
  const LogoutAdminAuthDto._();

  const factory LogoutAdminAuthDto({
    String? message,
  }) = _LogoutAdminAuthDto;

  /// Mapping dari domain entity ke DTO
  factory LogoutAdminAuthDto.fromDomain(LogoutAdminAuth auth) =>
      LogoutAdminAuthDto(
        message: auth.message,
      );

  /// Mapping dari DTO ke domain entity
  LogoutAdminAuth toDomain() => LogoutAdminAuth(
        message: message,
      );

  /// Parsing dari JSON API ke DTO
  factory LogoutAdminAuthDto.fromJson(Map<String, dynamic> json) =>
      _$LogoutAdminAuthDtoFromJson(json);

  /// Parsing langsung JSON ke domain entity
  static LogoutAdminAuth fromJsonData(Map<String, dynamic> json) =>
      LogoutAdminAuthDto.fromJson(json).toDomain();
}
