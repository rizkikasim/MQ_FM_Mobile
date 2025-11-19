part of 'category_bloc.dart';

@freezed
class CategoryEvent with _$CategoryEvent {
  const factory CategoryEvent.fetchAll() = _FetchAll;
  const factory CategoryEvent.reset() = _Reset;
}
