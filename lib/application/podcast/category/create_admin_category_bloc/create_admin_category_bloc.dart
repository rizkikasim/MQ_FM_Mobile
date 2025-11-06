import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/create_admin_categories.dart';
import 'package:mq_apps/infrastructure/interface/podcast/category/i_create_category_admin_repositories.dart';

part 'create_admin_category_event.dart';
part 'create_admin_category_state.dart';
part 'create_admin_category_bloc.freezed.dart';

@injectable
class CreateAdminCategoryBloc
    extends Bloc<CreateAdminCategoryEvent, CreateAdminCategoryState> {
  final ICreateCategoryAdminRepository iCreateCategoryAdminRepository;

  CreateAdminCategoryBloc(this.iCreateCategoryAdminRepository)
      : super(const CreateAdminCategoryState.initial()) {
    on<_CreateCategory>(_onCreateCategory);
  }

  Future<void> _onCreateCategory(
    _CreateCategory event,
    Emitter<CreateAdminCategoryState> emit,
  ) async {
    try {
      emit(const CreateAdminCategoryState.loadInProgress());

      final result = await iCreateCategoryAdminRepository.createCategory(
        name: event.name,
        imageFile: event.imageFile,
      );

      result.fold(
        (failure) => emit(CreateAdminCategoryState.loadFailure(failure)),
        (data) => emit(CreateAdminCategoryState.loadSuccess(data)),
      );
    } catch (e) {
      emit(
        CreateAdminCategoryState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }
}
