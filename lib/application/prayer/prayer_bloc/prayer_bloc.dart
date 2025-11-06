import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/prayer/prayer.dart';
import 'package:mq_apps/infrastructure/interface/prayer/i_prayer_repositories.dart';

part 'prayer_event.dart';
part 'prayer_state.dart';
part 'prayer_bloc.freezed.dart';

@injectable
class PrayerBloc extends Bloc<PrayerEvent, PrayerState> {
  final IPrayerRepository iPrayerRepository;

  PrayerBloc(this.iPrayerRepository) : super(const PrayerState.initial()) {
    on<_GetPrayers>(_onGetPrayers);
  }

  Future<void> _onGetPrayers(_GetPrayers event, Emitter<PrayerState> emit) async {
    try {
      emit(const PrayerState.loadInProgress());
      final result = await iPrayerRepository.getPrayerTimes(
        lat: event.lat,
        lon: event.lon,
      );

      result.fold(
        (failure) => emit(PrayerState.loadFailure(failure)),
        (data) => emit(PrayerState.loadSuccess(data)),
      );
    } catch (e) {
      emit(
        PrayerState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }
}
