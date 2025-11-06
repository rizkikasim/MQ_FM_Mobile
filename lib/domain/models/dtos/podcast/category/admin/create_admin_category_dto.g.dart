// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_admin_category_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CreateAdminCategoryDtoImpl _$$CreateAdminCategoryDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CreateAdminCategoryDtoImpl(
      message: json['message'] as String?,
      categoryId: (json['category_id'] as num?)?.toInt(),
      name: json['name'] as String?,
      image: json['image'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$$CreateAdminCategoryDtoImplToJson(
        _$CreateAdminCategoryDtoImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'category_id': instance.categoryId,
      'name': instance.name,
      'image': instance.image,
      'created_at': instance.createdAt,
    };
