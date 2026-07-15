import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/enteties/category_entity.dart';
import '../../domain/repos/category_repo.dart';

part 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final CategoryRepo repo;

  CategoryCubit(this.repo) : super(CategoryInitial());

  Future<void> getCategories(String merchantId) async {
    emit(CategoryLoading());
    final result = await repo.getAllCategories(merchantId: merchantId);
    result.fold(
      (error) => emit(CategoryError(error)),
      (categories) => emit(CategoryLoaded(categories)),
    );
  }
}
