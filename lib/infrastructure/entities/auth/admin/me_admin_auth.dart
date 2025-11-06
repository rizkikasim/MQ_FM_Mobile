import 'package:freezed_annotation/freezed_annotation.dart';

part 'me_admin_auth.freezed.dart';
part 'me_admin_auth.g.dart';

@freezed
class MeAdminAuth with _$MeAdminAuth {
  factory MeAdminAuth({
    String? message,
    int? id,
    String? username,
    String? email,
    String? role, // ✅ deteksi admin/user
    @JsonKey(name: 'profile_image') String? profileImage, // ✅ tambahkan field ini
  }) = _MeAdminAuth;

  factory MeAdminAuth.fromJson(Map<String, dynamic> json) =>
      _$MeAdminAuthFromJson(json);
}
