import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/domain/core/entities/logout_response.dart';
import 'package:mq_apps/infrastructure/interface/auth/user/i_auth.dart';

part 'logout_auth_event.dart';
part 'logout_auth_state.dart';
part 'logout_auth_bloc.freezed.dart';

@injectable
class LogoutAuthBloc extends Bloc<LogoutAuthEvent, LogoutAuthState> {
  final IAuthRepository iAuthRepository;

  LogoutAuthBloc(this.iAuthRepository)
      : super(const LogoutAuthState.initial()) {
    on<_Logout>(_onLogout);
  }

  Future<void> _onLogout(_Logout event, Emitter<LogoutAuthState> emit) async {
    try {
      emit(const LogoutAuthState.loadInProgress());

      final result = await iAuthRepository.logout();

      result.fold(
        (failure) => emit(LogoutAuthState.loadFailure(failure)),
        (data) => emit(LogoutAuthState.loadSuccess(data)),
      );
    } catch (e) {
      emit(
        LogoutAuthState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }
}
