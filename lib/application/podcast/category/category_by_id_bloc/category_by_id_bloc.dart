import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/category.dart';
import 'package:mq_apps/infrastructure/interface/podcast/category/i_category_repository.dart';

part 'category_by_id_event.dart';
part 'category_by_id_state.dart';
part 'category_by_id_bloc.freezed.dart';

@injectable
class CategoryByIdBloc extends Bloc<CategoryByIdEvent, CategoryByIdState> {
  final ICategoryRepository iCategoryRepository;

  CategoryByIdBloc(this.iCategoryRepository)
      : super(const CategoryByIdState.initial()) {
    on<_FetchById>(_onFetchById);
    on<_Reset>(_onReset);
  }

  /// 🔥 Fetch kategori berdasarkan ID
  Future<void> _onFetchById(
      _FetchById event, Emitter<CategoryByIdState> emit) async {
    try {
      emit(const CategoryByIdState.loadInProgress());

      final result = await iCategoryRepository.getCategoryDetail(event.id);

      result.fold(
        (failure) => emit(CategoryByIdState.loadFailure(failure)),
        (data) => emit(CategoryByIdState.loadSuccess(data)),
      );
    } catch (e) {
      emit(
        CategoryByIdState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }

  /// 🧹 Reset state ke awal (buat refresh manual)
  Future<void> _onReset(_Reset event, Emitter<CategoryByIdState> emit) async {
    emit(const CategoryByIdState.initial());
  }
}
