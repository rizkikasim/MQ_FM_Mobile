// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prayer_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PrayerDtoImpl _$$PrayerDtoImplFromJson(Map<String, dynamic> json) =>
    _$PrayerDtoImpl(
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : PrayerDataDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PrayerDtoImplToJson(_$PrayerDtoImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };

_$PrayerDataDtoImpl _$$PrayerDataDtoImplFromJson(Map<String, dynamic> json) =>
    _$PrayerDataDtoImpl(
      fajr: json['fajr'] as String?,
      dhuhr: json['dhuhr'] as String?,
      asr: json['asr'] as String?,
      maghrib: json['maghrib'] as String?,
      isha: json['isha'] as String?,
      date: json['date'] as String?,
      countdownNextPrayer: json['countdown_next_prayer'] as String?,
      created: json['created'] as String?,
    );

Map<String, dynamic> _$$PrayerDataDtoImplToJson(_$PrayerDataDtoImpl instance) =>
    <String, dynamic>{
      'fajr': instance.fajr,
      'dhuhr': instance.dhuhr,
      'asr': instance.asr,
      'maghrib': instance.maghrib,
      'isha': instance.isha,
      'date': instance.date,
      'countdown_next_prayer': instance.countdownNextPrayer,
      'created': instance.created,
    };
