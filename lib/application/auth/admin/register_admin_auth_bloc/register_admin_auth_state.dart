part of 'register_admin_auth_bloc.dart';

@freezed
class RegisterAdminAuthState with _$RegisterAdminAuthState {
  const factory RegisterAdminAuthState.initial() = _Initial;
  const factory RegisterAdminAuthState.loadInProgress() = _LoadInProgress;
  const factory RegisterAdminAuthState.loadSuccess(RegisterAdminAuth data) = _LoadSuccess;
  const factory RegisterAdminAuthState.loadFailure(Failure failure) = _LoadFailure;
}
