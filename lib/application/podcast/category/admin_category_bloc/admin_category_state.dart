part of 'admin_category_bloc.dart';

@freezed
class AdminCategoryState with _$AdminCategoryState {
  const factory AdminCategoryState.initial() = _Initial;
  const factory AdminCategoryState.loadInProgress() = _LoadInProgress;
  const factory AdminCategoryState.loadSuccess(AdminCategories data) =
      _LoadSuccess;
  const factory AdminCategoryState.loadFailure(Failure failure) =
      _LoadFailure;
}
