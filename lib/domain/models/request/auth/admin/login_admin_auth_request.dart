import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_admin_auth_request.freezed.dart';
part 'login_admin_auth_request.g.dart';

@freezed
class LoginAdminAuthRequest with _$LoginAdminAuthRequest {
  const LoginAdminAuthRequest._();

  const factory LoginAdminAuthRequest({
    required String email,
    required String password,
  }) = _LoginAdminAuthRequest;

  /// Parsing ke JSON untuk dikirim ke API
  factory LoginAdminAuthRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginAdminAuthRequestFromJson(json);

  /// Ubah object ke Map untuk request body Dio
  Map<String, dynamic> toBody() => toJson();
}
