part of 'prayer_bloc.dart';

@freezed
class PrayerEvent with _$PrayerEvent {
  const factory PrayerEvent.getPrayers({
    required double lat,
    required double lon,
  }) = _GetPrayers;
}
