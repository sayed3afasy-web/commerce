import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/database_services/cities_service.dart';
import '../domain/enteties/city_entity.dart';
import 'models/city_model.dart';

class CityServiceImp implements CitiesService {
  final supabase = Supabase.instance;

  @override
  Future<List<CityEntity>> getAllCities({required String tableName}) async {
    try {
      final result = await supabase.client.from(tableName).select();
      return result.map((e) {
        return CityModel.fromJson(e).cityEntityFromModel();
      }).toList();
    } on PostgrestException catch (e) {
      throw Exception('حدث خطأ أثناء جلب الأقسام: ${e.message}');
    } on SocketException {
      throw Exception('لا يوجد اتصال بالإنترنت.');
    } catch (e) {
      throw Exception('حدث خطأ غير متوقع أثناء جلب الأقسام.');
    }
  }
}
