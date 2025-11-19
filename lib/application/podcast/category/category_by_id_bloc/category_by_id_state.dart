part of 'category_by_id_bloc.dart';

@freezed
class CategoryByIdState with _$CategoryByIdState {
  const factory CategoryByIdState.initial() = _Initial;
  const factory CategoryByIdState.loadInProgress() = _LoadInProgress;
  const factory CategoryByIdState.loadSuccess(UserCategory category) =
      _LoadSuccess;
  const factory CategoryByIdState.loadFailure(Failure failure) = _LoadFailure;
}
