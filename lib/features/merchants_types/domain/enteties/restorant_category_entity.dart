import 'package:equatable/equatable.dart';

class RestorantCategoryEntity extends Equatable {
  final String id;
  final String name;
  final String cityId;

  const RestorantCategoryEntity(
      {required this.id, required this.name, required this.cityId});

  @override
  List<Object?> get props => [id, name, cityId];
}
