part of 'login_admin_auth_bloc.dart';

@freezed
class LoginAdminAuthState with _$LoginAdminAuthState {
  const factory LoginAdminAuthState.initial() = _Initial;
  const factory LoginAdminAuthState.loadInProgress() = _LoadInProgress;
  const factory LoginAdminAuthState.loadSuccess(LoginAdminAuth data) = _LoadSuccess;
  const factory LoginAdminAuthState.loadFailure(Failure failure) = _LoadFailure;
}
