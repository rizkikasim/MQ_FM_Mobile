import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/podcast/audio/audio_podcast.dart';
import 'package:mq_apps/infrastructure/interface/podcast/audio/i_audio_podcast.dart';

part 'audio_podcast_by_id_event.dart';
part 'audio_podcast_by_id_state.dart';
part 'audio_podcast_by_id_bloc.freezed.dart';

@injectable
class AudioPodcastByIdBloc
    extends Bloc<AudioPodcastByIdEvent, AudioPodcastByIdState> {
  final IAudioPodcastRepository iAudioPodcastRepository;

  AudioPodcastByIdBloc(this.iAudioPodcastRepository)
      : super(const AudioPodcastByIdState.initial()) {
    on<_FetchById>(_onFetchById);
    on<_Reset>(_onReset);
  }

  /// 🔥 Fetch detail audio podcast user berdasarkan ID
  Future<void> _onFetchById(
      _FetchById event, Emitter<AudioPodcastByIdState> emit) async {
    try {
      emit(const AudioPodcastByIdState.loadInProgress());

      final result = await iAudioPodcastRepository.getAudioDetail(event.id);

      result.fold(
        (failure) => emit(AudioPodcastByIdState.loadFailure(failure)),
        (data) => emit(AudioPodcastByIdState.loadSuccess(data)),
      );
    } catch (e) {
      emit(
        AudioPodcastByIdState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }

  /// 🧹 Reset state ke awal (buat refresh manual)
  Future<void> _onReset(
      _Reset event, Emitter<AudioPodcastByIdState> emit) async {
    emit(const AudioPodcastByIdState.initial());
  }
}
