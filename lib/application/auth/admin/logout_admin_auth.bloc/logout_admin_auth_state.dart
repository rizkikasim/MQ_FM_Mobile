part of 'logout_admin_auth_bloc.dart';

@freezed
class LogoutAdminAuthState with _$LogoutAdminAuthState {
  const factory LogoutAdminAuthState.initial() = _Initial;
  const factory LogoutAdminAuthState.loadInProgress() = _LoadInProgress;
  const factory LogoutAdminAuthState.loadSuccess(LogoutAdminAuth data) =
      _LoadSuccess;
  const factory LogoutAdminAuthState.loadFailure(Failure failure) =
      _LoadFailure;
}
