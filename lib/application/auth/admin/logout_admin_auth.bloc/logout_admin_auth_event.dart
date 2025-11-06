part of 'logout_admin_auth_bloc.dart';

@freezed
class LogoutAdminAuthEvent with _$LogoutAdminAuthEvent {
  const factory LogoutAdminAuthEvent.logoutAdmin({required String token}) =
      _LogoutAdmin;
}
