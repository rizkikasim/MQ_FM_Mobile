part of 'create_admin_category_bloc.dart';

@freezed
class CreateAdminCategoryState with _$CreateAdminCategoryState {
  const factory CreateAdminCategoryState.initial() = _Initial;
  const factory CreateAdminCategoryState.loadInProgress() = _LoadInProgress;
  const factory CreateAdminCategoryState.loadSuccess(
      CreateAdminCategories data) = _LoadSuccess;
  const factory CreateAdminCategoryState.loadFailure(Failure failure) =
      _LoadFailure;
}
