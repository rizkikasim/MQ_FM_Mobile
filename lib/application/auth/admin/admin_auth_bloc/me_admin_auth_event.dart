part of 'me_admin_auth_bloc.dart';

@freezed
class MeAdminAuthEvent with _$MeAdminAuthEvent {
  const factory MeAdminAuthEvent.getAdminProfile() = _GetAdminProfile;
}
