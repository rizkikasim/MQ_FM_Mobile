import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/me_admin_auth.dart';

part 'me_admin_auth_dto.freezed.dart';
part 'me_admin_auth_dto.g.dart';

@freezed
class MeAdminAuthDto with _$MeAdminAuthDto {
  const MeAdminAuthDto._();

  const factory MeAdminAuthDto({
    String? message,
    int? id,
    String? username,
    String? email,
    String? role,
    @JsonKey(name: 'profile_image') String? profileImage, // ✅ tambahkan ini
  }) = _MeAdminAuthDto;

  /// Mapping dari domain entity ke DTO
  factory MeAdminAuthDto.fromDomain(MeAdminAuth auth) => MeAdminAuthDto(
        message: auth.message,
        id: auth.id,
        username: auth.username,
        email: auth.email,
        role: auth.role,
        profileImage: auth.profileImage, // ✅ mapping domain → dto
      );

  /// Mapping dari DTO ke domain entity
  MeAdminAuth toDomain() => MeAdminAuth(
        message: message,
        id: id,
        username: username,
        email: email,
        role: role,
        profileImage: profileImage, // ✅ mapping dto → domain
      );

  /// Parsing dari JSON API ke DTO
  factory MeAdminAuthDto.fromJson(Map<String, dynamic> json) =>
      _$MeAdminAuthDtoFromJson(json);

  /// Parsing langsung JSON ke domain entity
  static MeAdminAuth fromJsonData(Map<String, dynamic> json) =>
      MeAdminAuthDto.fromJson(json).toDomain();
}
