import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/category.dart';

part 'category_dto.freezed.dart';
part 'category_dto.g.dart';

@freezed
class UserCategoryDto with _$UserCategoryDto {
  const UserCategoryDto._();

  const factory UserCategoryDto({
    int? status,
    String? message,
    dynamic data, // bisa list atau object tunggal
    String? timestamp,
    @JsonKey(name: 'admin_id') int? adminId,
    @JsonKey(name: 'trace_id') String? traceId,
  }) = _UserCategoryDto;

  factory UserCategoryDto.fromJson(Map<String, dynamic> json) =>
      _$UserCategoryDtoFromJson(json);

  UserCategory toDomain() {
    // handle data bisa List<CategoryDataDto> atau single CategoryDataDto
    List<CategoryData>? mappedData;

    if (data is List) {
      mappedData = (data as List)
          .map((e) => CategoryDataDto.fromJson(e as Map<String, dynamic>).toDomain())
          .toList();
    } else if (data is Map<String, dynamic>) {
      mappedData = [CategoryDataDto.fromJson(data as Map<String, dynamic>).toDomain()];
    }

    return UserCategory(
      status: status,
      message: message,
      data: mappedData,
      timestamp: timestamp,
      adminId: adminId,
      traceId: traceId,
    );
  }
}

@freezed
class CategoryDataDto with _$CategoryDataDto {
  const CategoryDataDto._();

  const factory CategoryDataDto({
    int? id,
    String? name,
    String? description,
    String? image,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
    @JsonKey(name: 'last_viewed_at') String? lastViewedAt,
  }) = _CategoryDataDto;

  factory CategoryDataDto.fromJson(Map<String, dynamic> json) =>
      _$CategoryDataDtoFromJson(json);

  CategoryData toDomain() => CategoryData(
        id: id,
        name: name,
        description: description,
        image: image,
        createdAt: createdAt,
        updatedAt: updatedAt,
        lastViewedAt: lastViewedAt,
      );
}
