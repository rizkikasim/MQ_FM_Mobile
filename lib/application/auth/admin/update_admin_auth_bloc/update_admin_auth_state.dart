part of 'update_admin_auth_bloc.dart';

@freezed
class UpdateAdminAuthState with _$UpdateAdminAuthState {
  const factory UpdateAdminAuthState.initial() = _Initial;
  const factory UpdateAdminAuthState.loadInProgress() = _LoadInProgress;
  const factory UpdateAdminAuthState.loadSuccess(UpdateAdminAuth data) = _LoadSuccess;
  const factory UpdateAdminAuthState.loadFailure(Failure failure) = _LoadFailure;
}
