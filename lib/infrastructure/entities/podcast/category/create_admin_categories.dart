import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_admin_categories.freezed.dart';
part 'create_admin_categories.g.dart';

@freezed
class CreateAdminCategories with _$CreateAdminCategories {
  factory CreateAdminCategories({
    String? message,
    int? categoryId,
    String? name,
    String? image,
    String? createdAt,
  }) = _CreateAdminCategories;

  factory CreateAdminCategories.fromJson(Map<String, dynamic> json) =>
      _$CreateAdminCategoriesFromJson(json);
}
