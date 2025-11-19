part of 'audio_podcast_bloc.dart';

@freezed
class AudioPodcastState with _$AudioPodcastState {
  const factory AudioPodcastState.initial() = _Initial;
  const factory AudioPodcastState.loadInProgress() = _LoadInProgress;
  const factory AudioPodcastState.loadSuccess(UserAudioPodcast data) = _LoadSuccess;
  const factory AudioPodcastState.loadFailure(Failure failure) = _LoadFailure;
}
