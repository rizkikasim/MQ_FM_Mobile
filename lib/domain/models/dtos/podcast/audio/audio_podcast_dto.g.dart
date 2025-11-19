// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_podcast_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserAudioPodcastDtoImpl _$$UserAudioPodcastDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$UserAudioPodcastDtoImpl(
      status: (json['status'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: json['data'],
      timestamp: json['timestamp'] as String?,
      adminId: (json['admin_id'] as num?)?.toInt(),
      traceId: json['trace_id'] as String?,
    );

Map<String, dynamic> _$$UserAudioPodcastDtoImplToJson(
        _$UserAudioPodcastDtoImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
      'timestamp': instance.timestamp,
      'admin_id': instance.adminId,
      'trace_id': instance.traceId,
    };

_$AudioDataDtoImpl _$$AudioDataDtoImplFromJson(Map<String, dynamic> json) =>
    _$AudioDataDtoImpl(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      description: json['description'] as String?,
      audioUrl: json['audio_url'] as String?,
      duration: (json['duration'] as num?)?.toInt(),
      durationFormatted: json['duration_formatted'] as String?,
      categoryId: (json['category_id'] as num?)?.toInt(),
      thumbnail: json['thumbnail'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$$AudioDataDtoImplToJson(_$AudioDataDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'audio_url': instance.audioUrl,
      'duration': instance.duration,
      'duration_formatted': instance.durationFormatted,
      'category_id': instance.categoryId,
      'thumbnail': instance.thumbnail,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
