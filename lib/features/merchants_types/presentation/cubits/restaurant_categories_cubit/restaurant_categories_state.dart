part of 'restaurant_categories_cubit.dart';

abstract class RestaurantCategoriesState {}

class RestaurantCategoriesInitial extends RestaurantCategoriesState {}

class RestaurantCategoriesLoading extends RestaurantCategoriesState {}

class RestaurantCategoriesSuccess extends RestaurantCategoriesState
    with EquatableMixin {
  final List<RestorantCategoryEntity> categories;

  RestaurantCategoriesSuccess({required this.categories});

  @override
  List<Object?> get props => [categories];
}

class RestaurantCategoriesFailure extends RestaurantCategoriesState {
  final String message;

  RestaurantCategoriesFailure(this.message);
}
