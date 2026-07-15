import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/database_services/restaurant_services.dart';
import '../../../core/services/storage_services/storage_services.dart';
import '../domain/enteties/merchent_entity.dart';
import 'models/merchent_model.dart';

class MerchentServiseImpl implements RestaurantsServices {
  final StorageServices storageService;
  final supabase = Supabase.instance;
  MerchentServiseImpl({required this.storageService});

  @override
  Future<List<MerchentEntity>> getRestaurantsByCategory(
      {required String tableName, required String categoryId}) async {
    try {
      List<MerchentEntity> restaurantEntity = [];
      var query = await supabase.client
          .from(tableName)
          .select()
          .eq('type_id', categoryId);

      query.map((data) {
        final restaurant = MerchentModel.fromJson(data);
        if (restaurant.image != null) {
          final path = supabase.client.storage
              .from('merchant_image')
              .getPublicUrl('images/${restaurant.image!}');
          restaurant.image = path;
        }

        restaurantEntity.add(restaurant.restaurantEntityFromModel());
      }).toList();
      return restaurantEntity;
    } catch (e) {
      throw Exception('Failed to fetch students: $e');
    }
  }

  @override
  Future<MerchentEntity> getRestaurantsById(
      {required String tableName,
      required String id,
      required String categoryId}) async {
    try {
      MerchentEntity restaurantEntity;
      var query = await supabase.client
          .from(tableName)
          .select()
          .eq('type_id', categoryId)
          .eq('id', id)
          .single();

      final restaurant = MerchentModel.fromJson(query);
      if (restaurant.image != null) {
        final path = supabase.client.storage
            .from('merchant_image')
            .getPublicUrl('images/${restaurant.image!}');
        restaurant.image = path;
      }
      restaurantEntity = restaurant.restaurantEntityFromModel();
      return restaurantEntity;
    } catch (e) {
      throw Exception('Failed to fetch students: $e');
    }
  }
}
