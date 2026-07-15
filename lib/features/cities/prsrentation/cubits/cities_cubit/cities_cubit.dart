import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/enteties/city_entity.dart';
import '../../../domain/repos/city_repo.dart';

part 'cities_state.dart';

class CitiesCubit extends Cubit<CitiesState> {
  final CityRepo service;

  CitiesCubit(this.service) : super(CitiesInitial());

  Future<void> fetchCities() async {
    final result = await service.getAllCities(tableName: 'cities');
    result.fold(
      (l) => emit(CitiesFailure(l.message)),
      (r) => emit(CitiesSuccess(r)),
    );
  }
}
