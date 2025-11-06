import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:mq_apps/infrastructure/entities/prayer/prayer.dart';

part 'prayer_api_service.g.dart';

@RestApi()
abstract class PrayerApiService {
  factory PrayerApiService(Dio dio, {String? baseUrl}) = _PrayerApiService;


  @GET('/prayer/times')
  Future<HttpResponse<Prayer>> getPrayerTimes({
    @Query('lat') required double lat,
    @Query('lon') required double lon,
  });
}
