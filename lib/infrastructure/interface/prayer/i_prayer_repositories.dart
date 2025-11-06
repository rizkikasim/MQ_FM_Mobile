import 'package:dartz/dartz.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/prayer/prayer.dart';

abstract class IPrayerRepository {
  Future<Either<Failure, Prayer>> getPrayerTimes({
    required double lat,
    required double lon,
  });
}
