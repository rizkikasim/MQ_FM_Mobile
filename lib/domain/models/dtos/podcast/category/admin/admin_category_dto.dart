import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/admin_categories.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/admin_category_item.dart';
import 'package:mq_apps/domain/models/dtos/podcast/category/admin/admin_category_item_dto.dart';

part 'admin_category_dto.freezed.dart';
part 'admin_category_dto.g.dart';

@freezed
class AdminCategoryDto with _$AdminCategoryDto {
  const AdminCategoryDto._();

  const factory AdminCategoryDto({
    String? message,
    @JsonKey(name: 'categories') List<AdminCategoryItemDto>? categories,
  }) = _AdminCategoryDto;

  /// 🔁 Domain → DTO
  factory AdminCategoryDto.fromDomain(AdminCategories entity) =>
      AdminCategoryDto(
        message: entity.message,
        categories: entity.categories
            ?.map((e) => AdminCategoryItemDto.fromDomain(e))
            .toList(),
      );

  /// 🔁 DTO → Domain
  AdminCategories toDomain() => AdminCategories(
        message: message,
        categories: categories?.map((e) => e.toDomain()).toList(),
      );

  factory AdminCategoryDto.fromJson(Map<String, dynamic> json) =>
      _$AdminCategoryDtoFromJson(json);

  static AdminCategories fromJsonData(Map<String, dynamic> json) =>
      AdminCategoryDto.fromJson(json).toDomain();
}
