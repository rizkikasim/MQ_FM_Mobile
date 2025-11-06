// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_admin_categories.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CreateAdminCategoriesImpl _$$CreateAdminCategoriesImplFromJson(
        Map<String, dynamic> json) =>
    _$CreateAdminCategoriesImpl(
      message: json['message'] as String?,
      categoryId: (json['categoryId'] as num?)?.toInt(),
      name: json['name'] as String?,
      image: json['image'] as String?,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$$CreateAdminCategoriesImplToJson(
        _$CreateAdminCategoriesImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'categoryId': instance.categoryId,
      'name': instance.name,
      'image': instance.image,
      'createdAt': instance.createdAt,
    };
