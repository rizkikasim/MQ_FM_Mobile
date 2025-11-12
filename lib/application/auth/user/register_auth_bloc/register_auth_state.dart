part of 'register_auth_bloc.dart';

@freezed
class RegisterAuthState with _$RegisterAuthState {
  const factory RegisterAuthState.initial() = _Initial;
  const factory RegisterAuthState.loadInProgress() = _LoadInProgress;
  const factory RegisterAuthState.loadSuccess(UserAuth data) = _LoadSuccess;
  const factory RegisterAuthState.loadFailure(Failure failure) = _LoadFailure;
}
