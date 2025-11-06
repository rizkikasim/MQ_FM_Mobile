import 'package:freezed_annotation/freezed_annotation.dart';

part 'prayer.freezed.dart';
part 'prayer.g.dart';

@freezed
class Prayer with _$Prayer {
  factory Prayer({
    String? message,
    PrayerData? data,
  }) = _Prayer;

  factory Prayer.fromJson(Map<String, dynamic> json) => _$PrayerFromJson(json);
}

@freezed
class PrayerData with _$PrayerData {
  factory PrayerData({
    String? fajr,
    String? dhuhr,
    String? asr,
    String? maghrib,
    String? isha,
    String? date,
    @JsonKey(name: 'countdown_next_prayer') String? countdownNextPrayer,
    String? created,
  }) = _PrayerData;

  factory PrayerData.fromJson(Map<String, dynamic> json) =>
      _$PrayerDataFromJson(json);
}
