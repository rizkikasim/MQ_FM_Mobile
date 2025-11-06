import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_category_item.freezed.dart';
part 'admin_category_item.g.dart';

@freezed
class AdminCategoryItem with _$AdminCategoryItem {
  const factory AdminCategoryItem({
    String? message,
    @JsonKey(name: 'category_id') int? categoryId,
    String? name,
    String? image,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _AdminCategoryItem;

  factory AdminCategoryItem.fromJson(Map<String, dynamic> json) =>
      _$AdminCategoryItemFromJson(json);
}
