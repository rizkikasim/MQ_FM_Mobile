import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_admin_auth.freezed.dart';
part 'update_admin_auth.g.dart';

@freezed
class UpdateAdminAuth with _$UpdateAdminAuth {
  factory UpdateAdminAuth({
    String? message,
    String? username,
    String? email,
    String? phone,
    String? profileImage,
    String? password,
    String? confirmPassword,
  }) = _UpdateAdminAuth;

  factory UpdateAdminAuth.fromJson(Map<String, dynamic> json) =>
      _$UpdateAdminAuthFromJson(json);
}
