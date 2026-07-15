import '../../../features/cities/domain/enteties/city_entity.dart';

abstract class CitiesService {
  Future<List<CityEntity>> getAllCities({required String tableName});
}
