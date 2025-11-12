part of 'register_auth_bloc.dart';

@freezed
class RegisterAuthEvent with _$RegisterAuthEvent {
  const factory RegisterAuthEvent.register({
    required String email,
    required String username,
    required String phone,
    required String password,
  }) = _Register;
}
