part of 'logout_auth_bloc.dart';

@freezed
class LogoutAuthEvent with _$LogoutAuthEvent {
  const factory LogoutAuthEvent.logout() = _Logout;
}
