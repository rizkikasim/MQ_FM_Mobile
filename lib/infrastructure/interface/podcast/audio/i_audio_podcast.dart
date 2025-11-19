import 'package:dartz/dartz.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/podcast/audio/audio_podcast.dart';

abstract class IAudioPodcastRepository {
  /// 🔹 Ambil semua podcast audio user
  Future<Either<Failure, UserAudioPodcast>> getAllAudio();

  /// 🔹 Ambil detail podcast audio berdasarkan ID
  Future<Either<Failure, UserAudioPodcast>> getAudioDetail(int id);
}
