import '../../domain/enteties/restorant_category_entity.dart';

class RestaurantCategoryModel {
  final String id;
  final String name;
  final String cityId;
  RestaurantCategoryModel(
      {required this.id, required this.name, required this.cityId});
  factory RestaurantCategoryModel.fromJson(Map<String, dynamic> data) {
    return RestaurantCategoryModel(
        id: data['id'], name: data['name'], cityId: data['city_id']);
  }
  RestorantCategoryEntity restaurantCategoryEntityFromModel() {
    return RestorantCategoryEntity(id: id, name: name, cityId: cityId);
  }
}
