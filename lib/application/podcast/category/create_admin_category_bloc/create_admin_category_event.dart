part of 'create_admin_category_bloc.dart';

@freezed
class CreateAdminCategoryEvent with _$CreateAdminCategoryEvent {
  const factory CreateAdminCategoryEvent.createCategory({
    required String name,
    File? imageFile,
  }) = _CreateCategory;
}
