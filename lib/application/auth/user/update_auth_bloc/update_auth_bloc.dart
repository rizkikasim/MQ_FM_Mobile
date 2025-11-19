import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/domain/models/request/auth/user/auth_request.dart';
import 'package:mq_apps/infrastructure/entities/auth/user/auth.dart';
import 'package:mq_apps/infrastructure/interface/auth/user/i_auth.dart';

part 'update_auth_event.dart';
part 'update_auth_state.dart';
part 'update_auth_bloc.freezed.dart';

@injectable
class UpdateAuthBloc extends Bloc<UpdateAuthEvent, UpdateAuthState> {
  final IAuthRepository iAuthRepository;

  UpdateAuthBloc(this.iAuthRepository)
      : super(const UpdateAuthState.initial()) {
    on<_Update>(_onUpdate);
  }

  Future<void> _onUpdate(
      _Update event, Emitter<UpdateAuthState> emit) async {
    try {
      emit(const UpdateAuthState.loadInProgress());

      /// 🔥 Bikin request lengkap
      final req = UpdateAuthRequest(
        email: event.email,
        username: event.username,
        phone: event.phone,
        password: event.password,
        initial: event.initial,
        primaryColor: event.primaryColor,
        backgroundTop: event.backgroundTop,
        backgroundDown: event.backgroundDown,
        textColor: event.textColor,

        /// 🔥 FILE GAMBAR
        profileImage: event.profileImage,
      );

      /// 🔥 Convert ke FormData (multipart)
      final formData = await req.toFormData();

      /// 🔥 Kirim ke repository
      final result = await iAuthRepository.updateUser(formData);

      result.fold(
        (failure) => emit(UpdateAuthState.loadFailure(failure)),
        (data) => emit(UpdateAuthState.loadSuccess(data)),
      );
    } catch (e) {
      emit(
        UpdateAuthState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }
}
