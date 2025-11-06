import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_admin_auth_request.freezed.dart';
part 'update_admin_auth_request.g.dart';

@freezed
class UpdateAdminAuthRequest with _$UpdateAdminAuthRequest {
  const UpdateAdminAuthRequest._();

  const factory UpdateAdminAuthRequest({
    String? username,
    String? email,
    String? phone,
    String? password,
    String? confirmPassword,
  }) = _UpdateAdminAuthRequest;

  /// Parsing dari JSON (kalau perlu reconstruct dari storage)
  factory UpdateAdminAuthRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateAdminAuthRequestFromJson(json);

  /// Ubah object ke Map untuk request body Dio
  Map<String, dynamic> toBody() => toJson();
}
