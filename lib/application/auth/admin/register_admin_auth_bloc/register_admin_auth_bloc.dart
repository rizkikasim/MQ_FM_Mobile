import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/register_admin_auth.dart';
import 'package:mq_apps/infrastructure/interface/auth/admin/i_register_admin_auth_repositories.dart';

part 'register_admin_auth_event.dart';
part 'register_admin_auth_state.dart';
part 'register_admin_auth_bloc.freezed.dart';

@injectable
class RegisterAdminAuthBloc
    extends Bloc<RegisterAdminAuthEvent, RegisterAdminAuthState> {
  final IRegisterAdminAuthRepository iRegisterAdminAuthRepository;

  RegisterAdminAuthBloc(this.iRegisterAdminAuthRepository)
      : super(const RegisterAdminAuthState.initial()) {
    on<_RegisterAdmin>(_onRegisterAdmin);
  }

  Future<void> _onRegisterAdmin(
      _RegisterAdmin event, Emitter<RegisterAdminAuthState> emit) async {
    try {
      emit(const RegisterAdminAuthState.loadInProgress());

      final result = await iRegisterAdminAuthRepository.registerAdmin(
        username: event.username,
        email: event.email,
        password: event.password,
      );

      result.fold(
        (failure) => emit(RegisterAdminAuthState.loadFailure(failure)),
        (data) => emit(RegisterAdminAuthState.loadSuccess(data)),
      );
    } catch (e) {
      emit(
        RegisterAdminAuthState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }
}
