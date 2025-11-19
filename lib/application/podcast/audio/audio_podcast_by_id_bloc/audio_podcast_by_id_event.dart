part of 'audio_podcast_by_id_bloc.dart';

@freezed
class AudioPodcastByIdEvent with _$AudioPodcastByIdEvent {
  /// 🔹 Fetch detail audio podcast berdasarkan ID
  const factory AudioPodcastByIdEvent.fetchById(int id) = _FetchById;

  /// 🔹 Reset state ke initial
  const factory AudioPodcastByIdEvent.reset() = _Reset;
}
