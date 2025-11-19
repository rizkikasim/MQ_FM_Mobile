part of 'update_auth_bloc.dart';

@freezed
class UpdateAuthEvent with _$UpdateAuthEvent {
  const factory UpdateAuthEvent.update({
    String? email,
    String? username,
    String? phone,
    String? password,
    File? profileImage,
    String? initial,
    String? primaryColor,
    String? backgroundTop,
    String? backgroundDown,
    String? textColor,
  }) = _Update;
}
