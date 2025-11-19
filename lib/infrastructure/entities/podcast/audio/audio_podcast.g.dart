// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_podcast.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserAudioPodcastImpl _$$UserAudioPodcastImplFromJson(
        Map<String, dynamic> json) =>
    _$UserAudioPodcastImpl(
      status: (json['status'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => AudioData.fromJson(e as Map<String, dynamic>))
          .toList(),
      timestamp: json['timestamp'] as String?,
      traceId: json['trace_id'] as String?,
      adminId: (json['admin_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$UserAudioPodcastImplToJson(
        _$UserAudioPodcastImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
      'timestamp': instance.timestamp,
      'trace_id': instance.traceId,
      'admin_id': instance.adminId,
    };

_$AudioDataImpl _$$AudioDataImplFromJson(Map<String, dynamic> json) =>
    _$AudioDataImpl(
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

Map<String, dynamic> _$$AudioDataImplToJson(_$AudioDataImpl instance) =>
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
