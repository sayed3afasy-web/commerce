part of 'merchentnt_cubit.dart';

abstract class RestaurantState {}

class RestaurantInitial extends RestaurantState {}

class RestaurantLoading extends RestaurantState {}

class RestaurantSuccess extends RestaurantState {
  final List<MerchentEntity> merchants;
  RestaurantSuccess({required this.merchants});
}

class RestaurantFailure extends RestaurantState {
  final String message;
  RestaurantFailure(this.message);
}
