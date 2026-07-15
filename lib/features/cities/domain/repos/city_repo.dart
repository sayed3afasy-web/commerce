import 'package:dartz/dartz.dart';

import '../../../../core/errors/class_failure.dart';
import '../../../../core/services/database_services/cities_service.dart';
import '../enteties/city_entity.dart';

class CityRepo {
  final CitiesService service;

  CityRepo({required this.service});

  Future<Either<Failure, List<CityEntity>>> getAllCities(
      {required String tableName}) async {
    try {
      final result = await service.getAllCities(tableName: tableName);
      return right(result);
    } catch (e) {
      return left(ServerFailure(message: e.toString()));
    }
  }
}
