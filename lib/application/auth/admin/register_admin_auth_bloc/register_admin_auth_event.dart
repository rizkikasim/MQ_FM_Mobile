part of 'register_admin_auth_bloc.dart';

@freezed
class RegisterAdminAuthEvent with _$RegisterAdminAuthEvent {
  const factory RegisterAdminAuthEvent.registerAdmin({
    required String username,
    required String email,
    required String password,
  }) = _RegisterAdmin;
}
