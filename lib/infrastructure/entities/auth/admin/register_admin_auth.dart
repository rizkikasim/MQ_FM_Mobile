import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_admin_auth.freezed.dart';
part 'register_admin_auth.g.dart';

@freezed
class RegisterAdminAuth with _$RegisterAdminAuth {
  factory RegisterAdminAuth({
    String? message,
    String? username,
    String? email,
    String? token,
  }) = _RegisterAdminAuth;

  factory RegisterAdminAuth.fromJson(Map<String, dynamic> json) =>
      _$RegisterAdminAuthFromJson(json);
}
