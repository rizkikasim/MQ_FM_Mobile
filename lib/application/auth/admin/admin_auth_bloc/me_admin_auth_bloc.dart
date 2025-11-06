import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/me_admin_auth.dart';
import 'package:mq_apps/infrastructure/interface/auth/admin/i_me_admin_auth_repositories.dart';

part 'me_admin_auth_event.dart';
part 'me_admin_auth_state.dart';
part 'me_admin_auth_bloc.freezed.dart';

@injectable
class MeAdminAuthBloc extends Bloc<MeAdminAuthEvent, MeAdminAuthState> {
  final IMeAdminAuthRepository iMeAdminAuthRepository;

  MeAdminAuthBloc(this.iMeAdminAuthRepository)
      : super(const MeAdminAuthState.initial()) {
    on<_GetAdminProfile>(_onGetAdminProfile);
  }

  Future<void> _onGetAdminProfile(
    _GetAdminProfile event,
    Emitter<MeAdminAuthState> emit,
  ) async {
    try {
      emit(const MeAdminAuthState.loadInProgress());

      final result = await iMeAdminAuthRepository.getAdminProfile();

      result.fold(
        (failure) => emit(MeAdminAuthState.loadFailure(failure)),
        (data) => emit(MeAdminAuthState.loadSuccess(data)),
      );
    } catch (e) {
      emit(
        MeAdminAuthState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }
}
