part of 'auth_bloc.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.me() = _Me;
  const factory AuthEvent.reset() = _Reset;
}
