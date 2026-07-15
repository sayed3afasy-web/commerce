part of 'cart_cubit.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItem> items;
  final String? restaurantId;

  CartLoaded({
    this.items = const [],
    this.restaurantId,
  });

  double get total => items.fold(0.0, (sum, item) => sum + item.totalPrice);

  CartLoaded copyWith({
    List<CartItem>? items,
    String? restaurantId,
  }) {
    return CartLoaded(
      items: items ?? List<CartItem>.from(this.items),
      restaurantId: restaurantId ?? this.restaurantId,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((c) => c.toJson()).toList(),
      'restaurantId': restaurantId,
    };
  }

  static CartLoaded fromJson(Map<String, dynamic> json) {
    final items = (json['items'] as List<dynamic>? ?? [])
        .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
        .toList();
    return CartLoaded(
      items: items,
      restaurantId: json['restaurantId'] as String?,
    );
  }
}
