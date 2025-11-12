import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/auth/user/auth.dart';
import 'package:mq_apps/infrastructure/interface/auth/user/i_auth.dart';

part 'register_auth_event.dart';
part 'register_auth_state.dart';
part 'register_auth_bloc.freezed.dart';

@injectable
class RegisterAuthBloc extends Bloc<RegisterAuthEvent, RegisterAuthState> {
  final IAuthRepository iAuthRepository;

  RegisterAuthBloc(this.iAuthRepository)
      : super(const RegisterAuthState.initial()) {
    on<_Register>(_onRegister);
  }

  Future<void> _onRegister(
    _Register event,
    Emitter<RegisterAuthState> emit,
  ) async {
    try {
      emit(const RegisterAuthState.loadInProgress());

      final result = await iAuthRepository.register(
        email: event.email,
        username: event.username,
        phone: event.phone,
        password: event.password,
      );

      result.fold(
        (failure) => emit(RegisterAuthState.loadFailure(failure)),
        (data) => emit(RegisterAuthState.loadSuccess(data)), // ✅ UserAuth
      );
    } catch (e) {
      emit(
        RegisterAuthState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }
}
