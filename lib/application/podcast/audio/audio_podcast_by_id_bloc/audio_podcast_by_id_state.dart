part of 'audio_podcast_by_id_bloc.dart';

@freezed
class AudioPodcastByIdState with _$AudioPodcastByIdState {
  const factory AudioPodcastByIdState.initial() = _Initial;
  const factory AudioPodcastByIdState.loadInProgress() = _LoadInProgress;
  const factory AudioPodcastByIdState.loadSuccess(UserAudioPodcast data) =
      _LoadSuccess;
  const factory AudioPodcastByIdState.loadFailure(Failure failure) =
      _LoadFailure;
}
