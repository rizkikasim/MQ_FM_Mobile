import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_admin_auth_request.freezed.dart';
part 'register_admin_auth_request.g.dart';

@freezed
class RegisterAdminAuthRequest with _$RegisterAdminAuthRequest {
  const RegisterAdminAuthRequest._();

  const factory RegisterAdminAuthRequest({
    required String username,
    required String email,
    required String password,
  }) = _RegisterAdminAuthRequest;

  /// Parsing dari JSON (opsional, misal untuk local mock data)
  factory RegisterAdminAuthRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterAdminAuthRequestFromJson(json);

  /// Ubah object ke Map untuk dikirim ke API
  Map<String, dynamic> toBody() => toJson();
}
