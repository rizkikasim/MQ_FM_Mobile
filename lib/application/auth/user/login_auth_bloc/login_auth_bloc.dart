import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/auth/user/auth.dart';
import 'package:mq_apps/infrastructure/interface/auth/user/i_auth.dart';

part 'login_auth_event.dart';
part 'login_auth_state.dart';
part 'login_auth_bloc.freezed.dart';

@injectable
class LoginAuthBloc extends Bloc<LoginAuthEvent, LoginAuthState> {
  final IAuthRepository iAuthRepository;

  LoginAuthBloc(this.iAuthRepository)
      : super(const LoginAuthState.initial()) {
    on<_Login>(_onLogin);
  }

  Future<void> _onLogin(_Login event, Emitter<LoginAuthState> emit) async {
    try {
      emit(const LoginAuthState.loadInProgress());

      final result = await iAuthRepository.login(
        identifier: event.identifier,
        password: event.password,
      );

      result.fold(
        (failure) => emit(LoginAuthState.loadFailure(failure)),
        (data) => emit(LoginAuthState.loadSuccess(data)), // ✅ data: UserAuth
      );
    } catch (e) {
      emit(
        LoginAuthState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }
}
