import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_admin_auth.freezed.dart';
part 'login_admin_auth.g.dart';

@freezed
class LoginAdminAuth with _$LoginAdminAuth {
  factory LoginAdminAuth({
    String? message,
    String? username,
    String? email,
    String? token,
  }) = _LoginAdminAuth;

  factory LoginAdminAuth.fromJson(Map<String, dynamic> json) =>
      _$LoginAdminAuthFromJson(json);
}
