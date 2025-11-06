import 'package:freezed_annotation/freezed_annotation.dart';

part 'logout_admin_auth.freezed.dart';
part 'logout_admin_auth.g.dart';

@freezed
class LogoutAdminAuth with _$LogoutAdminAuth {
  factory LogoutAdminAuth({
    String? message,
  }) = _LogoutAdminAuth;

  factory LogoutAdminAuth.fromJson(Map<String, dynamic> json) =>
      _$LogoutAdminAuthFromJson(json);
}
