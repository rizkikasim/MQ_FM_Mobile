import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mq_apps/infrastructure/entities/auth/user/profile_theme.dart';

part 'auth.freezed.dart';
part 'auth.g.dart';

@freezed
class UserAuth with _$UserAuth {
  factory UserAuth({
    int? status,
    String? message,
    UserData? data,
    String? timestamp,
    @JsonKey(name: 'trace_id') String? traceId,

    // 🔥 KHUSUS TAMBAHAN UNTUK UPDATE
    @JsonKey(name: 'admin_id') int? adminId,
  }) = _UserAuth;

  factory UserAuth.fromJson(Map<String, dynamic> json) =>
      _$UserAuthFromJson(json);
}

@freezed
class UserData with _$UserData {
  factory UserData({
    @JsonKey(name: 'UserID') int? userId,
    @JsonKey(name: 'Email') String? email,
    @JsonKey(name: 'Username') String? username,
    @JsonKey(name: 'Phone') String? phone,
    @JsonKey(name: 'Password') String? password,
    @JsonKey(name: 'ProfileImage') String? profileImage,
    @JsonKey(name: 'ProfileTheme') ProfileTheme? profileTheme,
    @JsonKey(name: 'Token') String? token,
    @JsonKey(name: 'CreatedAt') String? createdAt,
    @JsonKey(name: 'UpdatedAt') String? updatedAt,
  }) = _UserData;

  factory UserData.fromJson(Map<String, dynamic> json) =>
      _$UserDataFromJson(json);
}
