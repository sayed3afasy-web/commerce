import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/database_services/restaurant_categories_services.dart';
import '../domain/enteties/restorant_category_entity.dart';
import 'models/restaurant_category_model.dart';

class RestaurantCategoryServiceImpl implements RestaurantsCategoriesService {
  final supabase = Supabase.instance;

  @override
  Future<List<RestorantCategoryEntity>> getAllRestaurantsCategories(
      {required String tableName, required String cityId}) async {
    try {
      final result =
          await supabase.client.from(tableName).select().eq('city_id', cityId);
      return result.map((e) {
        return RestaurantCategoryModel.fromJson(e)
            .restaurantCategoryEntityFromModel();
      }).toList();
    } on PostgrestException catch (e) {
      throw Exception('حدث خطأ أثناء جلب الأقسام: ${e.message}');
    } on SocketException {
      throw Exception('لا يوجد اتصال بالإنترنت.');
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
