import '../../../features/merchents/domain/enteties/merchent_entity.dart';

abstract class RestaurantsServices {
  Future<List<MerchentEntity>> getRestaurantsByCategory(
      {required String tableName, required String categoryId});
  Future<MerchentEntity> getRestaurantsById(
      {required String tableName,
      required String id,
      required String categoryId});
}
