part of 'cities_cubit.dart';

abstract class CitiesState {}

class CitiesInitial extends CitiesState {}

class CitiesLoading extends CitiesState {}

class CitiesSuccess extends CitiesState with EquatableMixin {
  final List<CityEntity> citiies;

  CitiesSuccess(this.citiies);
  @override
  List<Object?> get props => [citiies];
}

class CitiesFailure extends CitiesState {
  final String message;

  CitiesFailure(this.message);
}
