import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mq_apps/domain/core/entities/logout_response.dart';
import 'package:mq_apps/infrastructure/entities/auth/user/auth.dart';
import 'package:mq_apps/infrastructure/entities/auth/user/profile_theme.dart';

part 'auth_dto.freezed.dart';
part 'auth_dto.g.dart';

@freezed
class UserAuthDto with _$UserAuthDto {
  const UserAuthDto._();

  const factory UserAuthDto({
    int? status,
    String? message,
    UserDataDto? data,
    String? timestamp,
    @JsonKey(name: 'trace_id') String? traceId,

    // 🔥 KHUSUS TAMBAHAN UNTUK UPDATE RESPONSE
    @JsonKey(name: 'admin_id') int? adminId,
  }) = _UserAuthDto;

  factory UserAuthDto.fromJson(Map<String, dynamic> json) =>
      _$UserAuthDtoFromJson(json);

  UserAuth toDomain() => UserAuth(
        status: status,
        message: message,
        data: data?.toDomain(),
        timestamp: timestamp,
        traceId: traceId,
        adminId: adminId,
      );
}

@freezed
class UserDataDto with _$UserDataDto {
  const UserDataDto._();

  const factory UserDataDto({
    @JsonKey(name: 'UserID') int? userId,
    @JsonKey(name: 'Email') String? email,
    @JsonKey(name: 'Username') String? username,
    @JsonKey(name: 'Phone') String? phone,
    @JsonKey(name: 'Password') String? password,
    @JsonKey(name: 'ProfileImage') String? profileImage,
    @JsonKey(name: 'ProfileTheme') ProfileThemeDto? profileTheme,
    @JsonKey(name: 'Token') String? token,
    @JsonKey(name: 'CreatedAt') String? createdAt,
    @JsonKey(name: 'UpdatedAt') String? updatedAt,
  }) = _UserDataDto;

  factory UserDataDto.fromJson(Map<String, dynamic> json) =>
      _$UserDataDtoFromJson(json);

  UserData toDomain() => UserData(
        userId: userId,
        email: email,
        username: username,
        phone: phone,
        password: password,
        profileImage: profileImage,
        profileTheme: profileTheme?.toDomain(),
        token: token,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}

@freezed
class ProfileThemeDto with _$ProfileThemeDto {
  const ProfileThemeDto._();

  const factory ProfileThemeDto({
    String? initial,
    @JsonKey(name: 'primary_color') String? primaryColor,
    @JsonKey(name: 'background_top') String? backgroundTop,
    @JsonKey(name: 'background_down') String? backgroundDown,
    @JsonKey(name: 'text_color') String? textColor,
  }) = _ProfileThemeDto;

  factory ProfileThemeDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileThemeDtoFromJson(json);

  ProfileTheme toDomain() => ProfileTheme(
        initial: initial,
        primaryColor: primaryColor,
        backgroundTop: backgroundTop,
        backgroundDown: backgroundDown,
        textColor: textColor,
      );
}

@freezed
class LogoutResponseDto with _$LogoutResponseDto {
  const LogoutResponseDto._();

  const factory LogoutResponseDto({
    int? status,
    String? message,
    String? timestamp,
    @JsonKey(name: 'admin_id') int? adminId,
    @JsonKey(name: 'trace_id') String? traceId,
  }) = _LogoutResponseDto;

  factory LogoutResponseDto.fromJson(Map<String, dynamic> json) =>
      _$LogoutResponseDtoFromJson(json);

  LogoutResponse toDomain() => LogoutResponse(
        status: status,
        message: message,
        timestamp: timestamp,
        adminId: adminId,
        traceId: traceId,
      );
}
