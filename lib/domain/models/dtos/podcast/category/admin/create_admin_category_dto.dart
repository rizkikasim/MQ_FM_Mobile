import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/create_admin_categories.dart';

part 'create_admin_category_dto.freezed.dart';
part 'create_admin_category_dto.g.dart';

@freezed
class CreateAdminCategoryDto with _$CreateAdminCategoryDto {
  const CreateAdminCategoryDto._();

  const factory CreateAdminCategoryDto({
    String? message,
    @JsonKey(name: 'category_id') int? categoryId,
    String? name,
    String? image,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _CreateAdminCategoryDto;

  /// Mapping dari domain entity ke DTO
  factory CreateAdminCategoryDto.fromDomain(CreateAdminCategories category) =>
      CreateAdminCategoryDto(
        message: category.message,
        categoryId: category.categoryId,
        name: category.name,
        image: category.image,
        createdAt: category.createdAt,
      );

  /// Mapping dari DTO ke domain entity
  CreateAdminCategories toDomain() => CreateAdminCategories(
        message: message,
        categoryId: categoryId,
        name: name,
        image: image,
        createdAt: createdAt,
      );

  /// Parsing dari JSON API ke DTO
  factory CreateAdminCategoryDto.fromJson(Map<String, dynamic> json) =>
      _$CreateAdminCategoryDtoFromJson(json);

  /// Parsing langsung JSON ke domain entity
  static CreateAdminCategories fromJsonData(Map<String, dynamic> json) =>
      CreateAdminCategoryDto.fromJson(json).toDomain();
}
