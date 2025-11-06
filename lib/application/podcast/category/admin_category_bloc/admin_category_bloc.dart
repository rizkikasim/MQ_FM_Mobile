import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/admin_categories.dart';
import 'package:mq_apps/infrastructure/interface/podcast/category/i_category_admin_repositories.dart';

part 'admin_category_event.dart';
part 'admin_category_state.dart';
part 'admin_category_bloc.freezed.dart';

@injectable
class AdminCategoryBloc extends Bloc<AdminCategoryEvent, AdminCategoryState> {
  final ICategoryAdminRepository iCategoryAdminRepository;

  AdminCategoryBloc(this.iCategoryAdminRepository)
      : super(const AdminCategoryState.initial()) {
    on<_GetAllCategories>(_onGetAllCategories);
  }

  Future<void> _onGetAllCategories(
    _GetAllCategories event,
    Emitter<AdminCategoryState> emit,
  ) async {
    try {
      emit(const AdminCategoryState.loadInProgress());

      final result = await iCategoryAdminRepository.getAllCategories();

      result.fold(
        (failure) => emit(AdminCategoryState.loadFailure(failure)),
        (data) => emit(AdminCategoryState.loadSuccess(data)),
      );
    } catch (e) {
      emit(
        AdminCategoryState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }
}
