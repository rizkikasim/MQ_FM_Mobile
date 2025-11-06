import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../infrastructure/entities/prayer/prayer.dart';

part 'prayer_dto.freezed.dart';
part 'prayer_dto.g.dart';

@freezed
class PrayerDto with _$PrayerDto {
  const PrayerDto._();

  const factory PrayerDto({
    String? message,
    PrayerDataDto? data,
  }) = _PrayerDto;

  /// Mapping dari domain entity ke DTO
  factory PrayerDto.fromDomain(Prayer prayer) => PrayerDto(
        message: prayer.message,
        data:
            prayer.data != null ? PrayerDataDto.fromDomain(prayer.data!) : null,
      );

  /// Mapping dari DTO ke domain entity
  Prayer toDomain() => Prayer(
        message: message,
        data: data?.toDomain(),
      );

  /// Parsing dari JSON API ke DTO
  factory PrayerDto.fromJson(Map<String, dynamic> json) =>
      _$PrayerDtoFromJson(json);

  /// Parsing langsung JSON ke domain entity
  static Prayer fromJsonData(Map<String, dynamic> json) =>
      PrayerDto.fromJson(json).toDomain();
}

@freezed
class PrayerDataDto with _$PrayerDataDto {
  const PrayerDataDto._();

  const factory PrayerDataDto({
    String? fajr,
    String? dhuhr,
    String? asr,
    String? maghrib,
    String? isha,
    String? date,
    @JsonKey(name: 'countdown_next_prayer') String? countdownNextPrayer,
    String? created,
  }) = _PrayerDataDto;

  factory PrayerDataDto.fromJson(Map<String, dynamic> json) =>
      _$PrayerDataDtoFromJson(json);

  factory PrayerDataDto.fromDomain(PrayerData data) => PrayerDataDto(
        fajr: data.fajr,
        dhuhr: data.dhuhr,
        asr: data.asr,
        maghrib: data.maghrib,
        isha: data.isha,
        date: data.date,
        countdownNextPrayer: data.countdownNextPrayer,
        created: data.created,
      );

  PrayerData toDomain() => PrayerData(
        fajr: fajr,
        dhuhr: dhuhr,
        asr: asr,
        maghrib: maghrib,
        isha: isha,
        date: date,
        countdownNextPrayer: countdownNextPrayer,
        created: created,
      );
}
