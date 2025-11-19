part of 'category_by_id_bloc.dart';

@freezed
class CategoryByIdEvent with _$CategoryByIdEvent {
  const factory CategoryByIdEvent.fetchById(int id) = _FetchById;
  const factory CategoryByIdEvent.reset() = _Reset;
}
