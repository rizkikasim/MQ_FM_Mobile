import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/logout_admin_auth.dart';
import 'package:mq_apps/infrastructure/interface/auth/admin/i_logout_admin_auth_repositories.dart';

part 'logout_admin_auth_event.dart';
part 'logout_admin_auth_state.dart';
part 'logout_admin_auth_bloc.freezed.dart';

@injectable
class LogoutAdminAuthBloc extends Bloc<LogoutAdminAuthEvent, LogoutAdminAuthState> {
  final ILogoutAdminAuthRepository iLogoutAdminAuthRepository;

  LogoutAdminAuthBloc(this.iLogoutAdminAuthRepository)
      : super(const LogoutAdminAuthState.initial()) {
    on<_LogoutAdmin>(_onLogoutAdmin);
  }

  Future<void> _onLogoutAdmin(
      _LogoutAdmin event, Emitter<LogoutAdminAuthState> emit) async {
    try {
      emit(const LogoutAdminAuthState.loadInProgress());

      final result = await iLogoutAdminAuthRepository.logoutAdmin(
        token: event.token,
      );

      result.fold(
        (failure) => emit(LogoutAdminAuthState.loadFailure(failure)),
        (data) => emit(LogoutAdminAuthState.loadSuccess(data)),
      );
    } catch (e) {
      emit(
        LogoutAdminAuthState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }
}
