part of 'products_cubit.dart';

abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductError extends ProductState {
  final String message;
  ProductError(this.message);
}

class ProductLoaded extends ProductState {
  final List<ProductEntity> products;
  ProductLoaded({this.products = const []});

  ProductLoaded copyWith({List<ProductEntity>? products}) {
    return ProductLoaded(products: products ?? this.products);
  }
}
