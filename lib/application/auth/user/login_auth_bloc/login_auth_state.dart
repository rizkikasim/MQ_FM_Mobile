part of 'login_auth_bloc.dart';

@freezed
class LoginAuthState with _$LoginAuthState {
  const factory LoginAuthState.initial() = _Initial;
  const factory LoginAuthState.loadInProgress() = _LoadInProgress;
  const factory LoginAuthState.loadSuccess(UserAuth data) = _LoadSuccess;
  const factory LoginAuthState.loadFailure(Failure failure) = _LoadFailure;
}
