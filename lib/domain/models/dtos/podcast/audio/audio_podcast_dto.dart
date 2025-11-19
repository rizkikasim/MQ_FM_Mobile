import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mq_apps/infrastructure/entities/podcast/audio/audio_podcast.dart';

part 'audio_podcast_dto.freezed.dart';
part 'audio_podcast_dto.g.dart';

@freezed
class UserAudioPodcastDto with _$UserAudioPodcastDto {
  const UserAudioPodcastDto._();

  const factory UserAudioPodcastDto({
    int? status,
    String? message,
    dynamic data, // bisa list atau object tunggal
    String? timestamp,
    @JsonKey(name: 'admin_id') int? adminId,
    @JsonKey(name: 'trace_id') String? traceId,
  }) = _UserAudioPodcastDto;

  factory UserAudioPodcastDto.fromJson(Map<String, dynamic> json) =>
      _$UserAudioPodcastDtoFromJson(json);

  /// 🔹 Konversi ke entity domain
  UserAudioPodcast toDomain() {
    List<AudioData>? mappedData;

    if (data is List) {
      mappedData = (data as List)
          .map((e) =>
              AudioDataDto.fromJson(e as Map<String, dynamic>).toDomain())
          .toList();
    } else if (data is Map<String, dynamic>) {
      mappedData = [
        AudioDataDto.fromJson(data as Map<String, dynamic>).toDomain()
      ];
    }

    return UserAudioPodcast(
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
class AudioDataDto with _$AudioDataDto {
  const AudioDataDto._();

  const factory AudioDataDto({
    int? id,
    String? title,
    String? description,
    @JsonKey(name: 'audio_url') String? audioUrl,
    int? duration,
    @JsonKey(name: 'duration_formatted') String? durationFormatted,
    @JsonKey(name: 'category_id') int? categoryId,
    String? thumbnail,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
  }) = _AudioDataDto;

  factory AudioDataDto.fromJson(Map<String, dynamic> json) =>
      _$AudioDataDtoFromJson(json);

  AudioData toDomain() => AudioData(
        id: id,
        title: title,
        description: description,
        audioUrl: audioUrl,
        duration: duration,
        durationFormatted: durationFormatted,
        categoryId: categoryId,
        thumbnail: thumbnail,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}
