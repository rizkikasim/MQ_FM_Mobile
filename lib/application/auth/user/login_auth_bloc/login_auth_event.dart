part of 'login_auth_bloc.dart';

@freezed
class LoginAuthEvent with _$LoginAuthEvent {
  const factory LoginAuthEvent.login({
    required String identifier,
    required String password,
  }) = _Login;
}
