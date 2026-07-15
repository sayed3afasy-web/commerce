import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/enteties/restorant_category_entity.dart';
import '../../../domain/repos/restorant_category_repo.dart';

part 'restaurant_categories_state.dart';

class RestorantCategoryCubit extends Cubit<RestaurantCategoriesState> {
  final RestorantCategoryRepo service;
  RestorantCategoryCubit({required this.service})
      : super(RestaurantCategoriesInitial());

  Future<void> fetchCategories({required String cityId}) async {
    emit(RestaurantCategoriesLoading());
    final result = await service.getAllRestorantCategories(
        tableName: 'merchant_types', cityId: cityId);
    result.fold(
      (l) => emit(RestaurantCategoriesFailure(l.message)),
      (r) {
        emit(RestaurantCategoriesSuccess(categories: r));
      },
    );
  }
}
