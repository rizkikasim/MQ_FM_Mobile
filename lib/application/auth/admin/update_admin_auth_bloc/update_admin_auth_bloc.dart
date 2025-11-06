import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/auth/admin/update_admin_auth.dart';
import 'package:mq_apps/infrastructure/interface/auth/admin/i_update_admin_auth_repositories.dart';

part 'update_admin_auth_event.dart';
part 'update_admin_auth_state.dart';
part 'update_admin_auth_bloc.freezed.dart';

@injectable
class UpdateAdminAuthBloc extends Bloc<UpdateAdminAuthEvent, UpdateAdminAuthState> {
  final IUpdateAdminAuthRepository iUpdateAdminAuthRepository;

  UpdateAdminAuthBloc(this.iUpdateAdminAuthRepository)
      : super(const UpdateAdminAuthState.initial()) {
    on<_UpdateAdmin>(_onUpdateAdmin);
  }

  Future<void> _onUpdateAdmin(
    _UpdateAdmin event,
    Emitter<UpdateAdminAuthState> emit,
  ) async {
    try {
      emit(const UpdateAdminAuthState.loadInProgress());

      final result = await iUpdateAdminAuthRepository.updateAdminProfile(
        username: event.username,
        email: event.email,
        phone: event.phone,
        password: event.password,
        confirmPassword: event.confirmPassword,
        profileImage: event.profileImage,
      );

      result.fold(
        (failure) => emit(UpdateAdminAuthState.loadFailure(failure)),
        (data) => emit(UpdateAdminAuthState.loadSuccess(data)),
      );
    } catch (e) {
      emit(
        UpdateAdminAuthState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }
}
