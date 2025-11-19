part of 'audio_podcast_bloc.dart';

@freezed
class AudioPodcastEvent with _$AudioPodcastEvent {
  const factory AudioPodcastEvent.fetchAll() = _FetchAll;
  const factory AudioPodcastEvent.reset() = _Reset;
}
