import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/depedencies.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/domain/data/remotes/prayer/prayer_api_service.dart';
import 'package:mq_apps/infrastructure/entities/prayer/prayer.dart';
import 'package:mq_apps/infrastructure/interface/prayer/i_prayer_repositories.dart';

@LazySingleton(as: IPrayerRepository)
class PrayerRepository implements IPrayerRepository {
  final PrayerApiService apiService = getIt<PrayerApiService>();

  @override
  Future<Either<Failure, Prayer>> getPrayerTimes({
    required double lat,
    required double lon,
  }) async {
    try {
      final response = await apiService.getPrayerTimes(lat: lat, lon: lon);

      final prayer = response.data;
      if (prayer == null) {
        throw GeneralException(message: 'Invalid response from API');
      }

      return Right(prayer);
    } on GeneralException catch (e) {
      return Left(GeneralFailure(message: e.message));
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }
}
