import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/admin_category_item.dart';

part 'admin_category_item_dto.freezed.dart';
part 'admin_category_item_dto.g.dart';

@freezed
class AdminCategoryItemDto with _$AdminCategoryItemDto {
  const AdminCategoryItemDto._();

  const factory AdminCategoryItemDto({
    String? message,
    @JsonKey(name: 'category_id') int? categoryId,
    String? name,
    String? image,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _AdminCategoryItemDto;

  /// 🔁 Domain → DTO
  factory AdminCategoryItemDto.fromDomain(AdminCategoryItem entity) =>
      AdminCategoryItemDto(
        message: entity.message,
        categoryId: entity.categoryId,
        name: entity.name,
        image: entity.image,
        createdAt: entity.createdAt,
      );

  /// 🔁 DTO → Domain
  AdminCategoryItem toDomain() => AdminCategoryItem(
        message: message,
        categoryId: categoryId,
        name: name,
        image: image,
        createdAt: createdAt,
      );

  factory AdminCategoryItemDto.fromJson(Map<String, dynamic> json) =>
      _$AdminCategoryItemDtoFromJson(json);
}
