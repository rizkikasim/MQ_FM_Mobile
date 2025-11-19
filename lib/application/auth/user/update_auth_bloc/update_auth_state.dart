part of 'update_auth_bloc.dart';

@freezed
class UpdateAuthState with _$UpdateAuthState {
  const factory UpdateAuthState.initial() = _Initial;
  const factory UpdateAuthState.loadInProgress() = _LoadInProgress;
  const factory UpdateAuthState.loadSuccess(UserAuth data) = _LoadSuccess;
  const factory UpdateAuthState.loadFailure(Failure failure) = _LoadFailure;
}
