import '../../../features/merchants_types/domain/enteties/restorant_category_entity.dart';

abstract class RestaurantsCategoriesService {
  Future<List<RestorantCategoryEntity>> getAllRestaurantsCategories(
      {required String tableName, required String cityId});
}
