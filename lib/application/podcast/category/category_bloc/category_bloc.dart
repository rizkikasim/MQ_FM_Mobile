import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:mq_apps/domain/core/common/error/failure.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/category.dart';
import 'package:mq_apps/infrastructure/interface/podcast/category/i_category_repository.dart';

part 'category_event.dart';
part 'category_state.dart';
part 'category_bloc.freezed.dart';

@injectable
class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final ICategoryRepository iCategoryRepository;

  CategoryBloc(this.iCategoryRepository) : super(const CategoryState.initial()) {
    on<_FetchAll>(_onFetchAll);
    on<_Reset>(_onReset);
  }

  /// 🔥 Fetch semua kategori user
  Future<void> _onFetchAll(_FetchAll event, Emitter<CategoryState> emit) async {
    try {
      emit(const CategoryState.loadInProgress());

      final result = await iCategoryRepository.getAllCategories();

      result.fold(
        (failure) => emit(CategoryState.loadFailure(failure)),
        (data) => emit(CategoryState.loadSuccess(data)),
      );
    } catch (e) {
      emit(
        CategoryState.loadFailure(
          ServerFailure(message: e.toString(), errorCode: 400),
        ),
      );
    }
  }

  /// 🧹 Reset state ke awal (buat refresh manual)
  Future<void> _onReset(_Reset event, Emitter<CategoryState> emit) async {
    emit(const CategoryState.initial());
  }
}
