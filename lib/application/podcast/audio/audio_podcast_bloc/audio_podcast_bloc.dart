import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/podcast/audio/audio_podcast.dart';
import 'package:mq_apps/infrastructure/interface/podcast/audio/i_audio_podcast.dart';

part 'audio_podcast_event.dart';
part 'audio_podcast_state.dart';
part 'audio_podcast_bloc.freezed.dart';

@injectable
class AudioPodcastBloc extends Bloc<AudioPodcastEvent, AudioPodcastState> {
  final IAudioPodcastRepository iAudioPodcastRepository;

  AudioPodcastBloc(this.iAudioPodcastRepository)
      : super(const AudioPodcastState.initial()) {
    on<_FetchAll>(_onFetchAll);
    on<_Reset>(_onReset);
  }

  /// 🔥 Fetch semua audio podcast user
  Future<void> _onFetchAll(
      _FetchAll event, Emitter<AudioPodcastState> emit) async {
    try {
      emit(const AudioPodcastState.loadInProgress());

      final result = await iAudioPodcastRepository.getAllAudio();

      result.fold(
        (failure) => emit(AudioPodcastState.loadFailure(failure)),
        (data) => emit(AudioPodcastState.loadSuccess(data)),
      );
    } catch (e) {
      emit(
        AudioPodcastState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }

  /// 🧹 Reset state ke awal (buat refresh manual)
  Future<void> _onReset(_Reset event, Emitter<AudioPodcastState> emit) async {
    emit(const AudioPodcastState.initial());
  }
}
