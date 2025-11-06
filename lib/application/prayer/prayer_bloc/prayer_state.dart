part of 'prayer_bloc.dart';

@freezed
class PrayerState with _$PrayerState {
  const factory PrayerState.initial() = _Initial;
  const factory PrayerState.loadInProgress() = _LoadInProgress;
  const factory PrayerState.loadSuccess(Prayer data) = _LoadSuccess;
  const factory PrayerState.loadFailure(Failure failure) = _LoadFailure;
}
