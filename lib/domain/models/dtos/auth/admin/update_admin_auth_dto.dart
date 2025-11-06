import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/update_admin_auth.dart';

part 'update_admin_auth_dto.freezed.dart';
part 'update_admin_auth_dto.g.dart';

@freezed
class UpdateAdminAuthDto with _$UpdateAdminAuthDto {
  const UpdateAdminAuthDto._();

  const factory UpdateAdminAuthDto({
    String? message,
    String? username,
    String? email,
    String? phone,
    String? profileImage,
  }) = _UpdateAdminAuthDto;

  /// Mapping dari domain entity ke DTO
  factory UpdateAdminAuthDto.fromDomain(UpdateAdminAuth auth) =>
      UpdateAdminAuthDto(
        message: auth.message,
        username: auth.username,
        email: auth.email,
        phone: auth.phone,
        profileImage: auth.profileImage,
      );

  /// Mapping dari DTO ke domain entity
  UpdateAdminAuth toDomain() => UpdateAdminAuth(
        message: message,
        username: username,
        email: email,
        phone: phone,
        profileImage: profileImage,
      );

  /// Parsing dari JSON API ke DTO
  factory UpdateAdminAuthDto.fromJson(Map<String, dynamic> json) =>
      _$UpdateAdminAuthDtoFromJson(json);

  /// Parsing langsung JSON ke domain entity
  static UpdateAdminAuth fromJsonData(Map<String, dynamic> json) =>
      UpdateAdminAuthDto.fromJson(json).toDomain();
}
