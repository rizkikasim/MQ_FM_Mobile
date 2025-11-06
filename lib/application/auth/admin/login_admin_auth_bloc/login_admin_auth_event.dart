part of 'login_admin_auth_bloc.dart';

@freezed
class LoginAdminAuthEvent with _$LoginAdminAuthEvent {
  const factory LoginAdminAuthEvent.loginAdmin({
    required String email,
    required String password,
  }) = _LoginAdmin;
}
