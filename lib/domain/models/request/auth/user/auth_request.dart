import 'dart:io';
import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_request.freezed.dart';
part 'auth_request.g.dart';

@freezed
class AuthRequest with _$AuthRequest {
  const AuthRequest._();

  const factory AuthRequest({
    String? email,
    String? username,
    String? phone,
    String? identifier,
    required String password,
  }) = _AuthRequest;

  factory AuthRequest.fromJson(Map<String, dynamic> json) =>
      _$AuthRequestFromJson(json);

  Map<String, dynamic> toBody() => toJson();
}

@freezed
class LogoutRequest with _$LogoutRequest {
  const LogoutRequest._();

  const factory LogoutRequest() = _LogoutRequest;

  factory LogoutRequest.fromJson(Map<String, dynamic> json) =>
      _$LogoutRequestFromJson(json);

  Map<String, dynamic> toBody() => {};
}

@freezed
class UpdateAuthRequest with _$UpdateAuthRequest {
  const UpdateAuthRequest._();

  const factory UpdateAuthRequest({
    @JsonKey(name: 'new_email') String? email,
    @JsonKey(name: 'new_username') String? username,
    @JsonKey(name: 'new_phone') String? phone,
    @JsonKey(name: 'new_password') String? password,

    /// 🔥 file yang user pilih
    @JsonKey(ignore: true) File? profileImage,

    String? initial,
    @JsonKey(name: 'primary_color') String? primaryColor,
    @JsonKey(name: 'background_top') String? backgroundTop,
    @JsonKey(name: 'background_down') String? backgroundDown,
    @JsonKey(name: 'text_color') String? textColor,
  }) = _UpdateAuthRequest;

  factory UpdateAuthRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateAuthRequestFromJson(json);

  /// 🔥🔥🔥 DI SINI KUNCI MULTIPART
  Future<FormData> toFormData() async {
    final Map<String, dynamic> fields = {
      "new_email": email,
      "new_username": username,
      "new_phone": phone,
      "new_password": password,
      "initial": initial,
      "primary_color": primaryColor,
      "background_top": backgroundTop,
      "background_down": backgroundDown,
      "text_color": textColor,
    };

    final form = FormData.fromMap(fields);

    if (profileImage != null) {
      form.files.add(
        MapEntry(
          "new_profile_image",
          await MultipartFile.fromFile(
            profileImage!.path,
            filename: profileImage!.path.split("/").last,
          ),
        ),
      );
    }

    return form;
  }
}
