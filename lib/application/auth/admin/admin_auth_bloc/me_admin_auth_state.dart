part of 'me_admin_auth_bloc.dart';

@freezed
class MeAdminAuthState with _$MeAdminAuthState {
  const factory MeAdminAuthState.initial() = _Initial;
  const factory MeAdminAuthState.loadInProgress() = _LoadInProgress;
  const factory MeAdminAuthState.loadSuccess(MeAdminAuth data) = _LoadSuccess;
  const factory MeAdminAuthState.loadFailure(Failure failure) = _LoadFailure;
}
