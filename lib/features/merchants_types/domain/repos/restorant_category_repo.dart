import 'package:dartz/dartz.dart';

import '../../../../core/errors/class_failure.dart';
import '../../../../core/services/database_services/restaurant_categories_services.dart';
import '../enteties/restorant_category_entity.dart';

class RestorantCategoryRepo {
  final RestaurantsCategoriesService service;

  RestorantCategoryRepo({required this.service});

  Future<Either<Failure, List<RestorantCategoryEntity>>>
      getAllRestorantCategories(
          {required String tableName, required String cityId}) async {
    try {
      final result = await service.getAllRestaurantsCategories(
          tableName: tableName, cityId: cityId);
      return right(result);
    } catch (e) {
      return left(ServerFailure(message: e.toString()));
    }
  }
}
