import 'package:freezed_annotation/freezed_annotation.dart';

part 'category.freezed.dart';
part 'category.g.dart';

@freezed
class UserCategory with _$UserCategory {
  factory UserCategory({
    int? status,
    String? message,
    List<CategoryData>? data,
    String? timestamp,
    @JsonKey(name: 'trace_id') String? traceId,

    // 🔥 KHUSUS TAMBAHAN UNTUK ADMIN RESPONSE
    @JsonKey(name: 'admin_id') int? adminId,
  }) = _UserCategory;

  factory UserCategory.fromJson(Map<String, dynamic> json) =>
      _$UserCategoryFromJson(json);
}

@freezed
class CategoryData with _$CategoryData {
  factory CategoryData({
    int? id,
    String? name,
    String? description,
    String? image,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
    @JsonKey(name: 'last_viewed_at') String? lastViewedAt,
  }) = _CategoryData;

  factory CategoryData.fromJson(Map<String, dynamic> json) =>
      _$CategoryDataFromJson(json);
}
