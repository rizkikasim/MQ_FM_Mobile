import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/auth/user/auth.dart';
import 'package:mq_apps/infrastructure/interface/auth/user/i_auth.dart';

// ⬅ untuk hapus semua preference (token, email, warna, dll)
import 'package:mq_apps/domain/core/helper/preference_helper.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final IAuthRepository iAuthRepository;

  AuthBloc(this.iAuthRepository) : super(const AuthState.initial()) {
    // ✅ Handle event "me"
    on<_Me>(_onMe);

    // ✅ Handle event "reset" untuk refresh data
    on<_Reset>(_onReset);
  }

  /// 🔥 Re-fetch data user (endpoint /me)
  Future<void> _onMe(_Me event, Emitter<AuthState> emit) async {
    try {
      emit(const AuthState.loadInProgress());

      final result = await iAuthRepository.me();

      await result.fold(
        (failure) async {
          final msg = failure.message ?? "";

          final isTokenInvalid =
              failure.errorCode == 401 ||
              msg.contains("akun tidak ditemukan") ||
              msg.contains("token tidak valid") ||
              msg.contains("token sudah tidak aktif") ||
              msg.contains("expired") ||
              msg.contains("kadaluarsa");

          if (isTokenInvalid) {
            // 🔥 Auto logout — hapus semua preference
            await clearPreferences();

            emit(const AuthState.unauthenticated());
            return;
          }

          emit(AuthState.loadFailure(failure));
        },
        (data) async {
          emit(AuthState.loadSuccess(data));
        },
      );
    } catch (e) {
      emit(
        AuthState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }

  /// 🧹 Reset state ke awal sebelum re-fetch (buat pull-to-refresh)
  Future<void> _onReset(_Reset event, Emitter<AuthState> emit) async {
    emit(const AuthState.initial());
  }
}
