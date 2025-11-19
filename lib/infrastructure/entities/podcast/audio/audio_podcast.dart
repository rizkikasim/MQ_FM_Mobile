import 'package:freezed_annotation/freezed_annotation.dart';

part 'audio_podcast.freezed.dart';
part 'audio_podcast.g.dart';

@freezed
class UserAudioPodcast with _$UserAudioPodcast {
  factory UserAudioPodcast({
    int? status,
    String? message,
    List<AudioData>? data,
    String? timestamp,
    @JsonKey(name: 'trace_id') String? traceId,

    // 🔥 KHUSUS TAMBAHAN UNTUK ADMIN RESPONSE
    @JsonKey(name: 'admin_id') int? adminId,
  }) = _UserAudioPodcast;

  factory UserAudioPodcast.fromJson(Map<String, dynamic> json) =>
      _$UserAudioPodcastFromJson(json);
}

@freezed
class AudioData with _$AudioData {
  factory AudioData({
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
  }) = _AudioData;

  factory AudioData.fromJson(Map<String, dynamic> json) =>
      _$AudioDataFromJson(json);
}
