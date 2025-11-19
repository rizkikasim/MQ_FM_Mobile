part of 'logout_auth_bloc.dart';

@freezed
class LogoutAuthState with _$LogoutAuthState {
  const factory LogoutAuthState.initial() = _Initial;
  const factory LogoutAuthState.loadInProgress() = _LoadInProgress;
  const factory LogoutAuthState.loadSuccess(LogoutResponse data) = _LoadSuccess;
  const factory LogoutAuthState.loadFailure(Failure failure) = _LoadFailure;
}
