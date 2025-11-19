import 'package:dio/dio.dart';
import 'package:mq_apps/domain/models/dtos/podcast/audio/audio_podcast_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'audio_podcast_api_service.g.dart';

@RestApi()
abstract class AudioPodcastApiService {
  factory AudioPodcastApiService(Dio dio, {String? baseUrl}) =
      _AudioPodcastApiService;

  /// 🔹 Ambil semua podcast audio user
  @GET('/podcast/user/audio/all')
  Future<UserAudioPodcastDto> getAllAudio();

  /// 🔹 Ambil detail podcast audio berdasarkan ID
  ///
  /// Contoh endpoint: `/podcast/user/audio/detail?id=7`
  @GET('/podcast/user/audio/detail')
  Future<UserAudioPodcastDto> getAudioDetail(
    @Query('id') int id,
  );
}
