import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/admin_category_item.dart';

part 'admin_categories.freezed.dart';
part 'admin_categories.g.dart';

@freezed
class AdminCategories with _$AdminCategories {
  const factory AdminCategories({
    String? message,
    @JsonKey(name: 'categories') List<AdminCategoryItem>? categories,
  }) = _AdminCategories;

  factory AdminCategories.fromJson(Map<String, dynamic> json) =>
      _$AdminCategoriesFromJson(json);
}
