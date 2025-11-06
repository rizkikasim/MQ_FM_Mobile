part of 'update_admin_auth_bloc.dart';

@freezed
class UpdateAdminAuthEvent with _$UpdateAdminAuthEvent {
  const factory UpdateAdminAuthEvent.updateAdmin({
    String? username,
    String? email,
    String? phone,
    String? password,
    String? confirmPassword,
    File? profileImage,
  }) = _UpdateAdmin;
}
