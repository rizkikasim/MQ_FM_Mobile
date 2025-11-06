// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_category_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminCategoryDtoImpl _$$AdminCategoryDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$AdminCategoryDtoImpl(
      message: json['message'] as String?,
      categories: (json['categories'] as List<dynamic>?)
          ?.map((e) => AdminCategoryItemDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$AdminCategoryDtoImplToJson(
        _$AdminCategoryDtoImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'categories': instance.categories,
    };
