// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserCategoryDtoImpl _$$UserCategoryDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$UserCategoryDtoImpl(
      status: (json['status'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: json['data'],
      timestamp: json['timestamp'] as String?,
      adminId: (json['admin_id'] as num?)?.toInt(),
      traceId: json['trace_id'] as String?,
    );

Map<String, dynamic> _$$UserCategoryDtoImplToJson(
        _$UserCategoryDtoImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
      'timestamp': instance.timestamp,
      'admin_id': instance.adminId,
      'trace_id': instance.traceId,
    };

_$CategoryDataDtoImpl _$$CategoryDataDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CategoryDataDtoImpl(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      description: json['description'] as String?,
      image: json['image'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      lastViewedAt: json['last_viewed_at'] as String?,
    );

Map<String, dynamic> _$$CategoryDataDtoImplToJson(
        _$CategoryDataDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'image': instance.image,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'last_viewed_at': instance.lastViewedAt,
    };
