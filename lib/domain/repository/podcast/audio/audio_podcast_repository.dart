import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/depedencies.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/domain/data/remotes/podcast/audio/audio_podcast_api_service.dart';
import 'package:mq_apps/infrastructure/entities/podcast/audio/audio_podcast.dart';
import 'package:mq_apps/infrastructure/interface/podcast/audio/i_audio_podcast.dart';

@LazySingleton(as: IAudioPodcastRepository)
class AudioPodcastRepository implements IAudioPodcastRepository {
  final AudioPodcastApiService apiService = getIt<AudioPodcastApiService>();

  /// 🔹 Ambil semua podcast audio user
  @override
  Future<Either<Failure, UserAudioPodcast>> getAllAudio() async {
    try {
      final dto = await apiService.getAllAudio();
      return Right(dto.toDomain());
    } on DioException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        errorCode: e.response?.statusCode ?? 500,
      ));
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }

  /// 🔹 Ambil detail podcast audio berdasarkan ID
  @override
  Future<Either<Failure, UserAudioPodcast>> getAudioDetail(int id) async {
    try {
      final dto = await apiService.getAudioDetail(id);
      return Right(dto.toDomain());
    } on DioException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        errorCode: e.response?.statusCode ?? 500,
      ));
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }
}
