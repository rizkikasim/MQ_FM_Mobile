part of 'auth_bloc.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.loadInProgress() = _LoadInProgress;
  const factory AuthState.loadSuccess(UserAuth data) = _LoadSuccess;
  const factory AuthState.loadFailure(Failure failure) = _LoadFailure;

  /// 🔥 Tambahan — state khusus token invalid / kadaluarsa
  const factory AuthState.unauthenticated() = _Unauthenticated;
}
