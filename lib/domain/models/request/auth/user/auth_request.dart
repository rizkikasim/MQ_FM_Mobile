import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_request.freezed.dart';
part 'auth_request.g.dart';

@freezed
class AuthRequest with _$AuthRequest {
  const AuthRequest._();

  /// 🔹 bisa dipakai untuk register & login
  const factory AuthRequest({
    String? email,        // opsional (buat register)
    String? username,     // opsional (buat register)
    String? phone,        // opsional (buat register)
    String? identifier,   // bisa email / username / phone (buat login)
    required String password,
  }) = _AuthRequest;

  factory AuthRequest.fromJson(Map<String, dynamic> json) =>
      _$AuthRequestFromJson(json);

  /// ubah ke JSON buat body request Dio
  Map<String, dynamic> toBody() => toJson();
}
