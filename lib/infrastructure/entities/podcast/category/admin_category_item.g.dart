// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_category_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminCategoryItemImpl _$$AdminCategoryItemImplFromJson(
        Map<String, dynamic> json) =>
    _$AdminCategoryItemImpl(
      message: json['message'] as String?,
      categoryId: (json['category_id'] as num?)?.toInt(),
      name: json['name'] as String?,
      image: json['image'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$$AdminCategoryItemImplToJson(
        _$AdminCategoryItemImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'category_id': instance.categoryId,
      'name': instance.name,
      'image': instance.image,
      'created_at': instance.createdAt,
    };
