part of 'category_bloc.dart';

@freezed
class CategoryState with _$CategoryState {
  const factory CategoryState.initial() = _Initial;
  const factory CategoryState.loadInProgress() = _LoadInProgress;
  const factory CategoryState.loadSuccess(UserCategory categories) = _LoadSuccess;
  const factory CategoryState.loadFailure(Failure failure) = _LoadFailure;
}
