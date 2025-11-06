// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_categories.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminCategoriesImpl _$$AdminCategoriesImplFromJson(
        Map<String, dynamic> json) =>
    _$AdminCategoriesImpl(
      message: json['message'] as String?,
      categories: (json['categories'] as List<dynamic>?)
          ?.map((e) => AdminCategoryItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$AdminCategoriesImplToJson(
        _$AdminCategoriesImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'categories': instance.categories,
    };
