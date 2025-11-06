// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prayer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PrayerImpl _$$PrayerImplFromJson(Map<String, dynamic> json) => _$PrayerImpl(
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : PrayerData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PrayerImplToJson(_$PrayerImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };

_$PrayerDataImpl _$$PrayerDataImplFromJson(Map<String, dynamic> json) =>
    _$PrayerDataImpl(
      fajr: json['fajr'] as String?,
      dhuhr: json['dhuhr'] as String?,
      asr: json['asr'] as String?,
      maghrib: json['maghrib'] as String?,
      isha: json['isha'] as String?,
      date: json['date'] as String?,
      countdownNextPrayer: json['countdown_next_prayer'] as String?,
      created: json['created'] as String?,
    );

Map<String, dynamic> _$$PrayerDataImplToJson(_$PrayerDataImpl instance) =>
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
