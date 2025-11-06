import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/login_admin_auth.dart';
import 'package:mq_apps/infrastructure/interface/auth/admin/i_login_admin_auth_repositories.dart';

part 'login_admin_auth_event.dart';
part 'login_admin_auth_state.dart';
part 'login_admin_auth_bloc.freezed.dart';

@injectable
class LoginAdminAuthBloc extends Bloc<LoginAdminAuthEvent, LoginAdminAuthState> {
  final ILoginAdminAuthRepository iLoginAdminAuthRepository;

  LoginAdminAuthBloc(this.iLoginAdminAuthRepository)
      : super(const LoginAdminAuthState.initial()) {
    on<_LoginAdmin>(_onLoginAdmin);
  }

  Future<void> _onLoginAdmin(
      _LoginAdmin event, Emitter<LoginAdminAuthState> emit) async {
    try {
      emit(const LoginAdminAuthState.loadInProgress());

      final result = await iLoginAdminAuthRepository.loginAdmin(
        email: event.email,
        password: event.password,
      );

      result.fold(
        (failure) => emit(LoginAdminAuthState.loadFailure(failure)),
        (data) => emit(LoginAdminAuthState.loadSuccess(data)),
      );
    } catch (e) {
      emit(
        LoginAdminAuthState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }
}
