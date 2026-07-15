import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/enteties/product_entity.dart';
import '../../../domain/repos/product_repo.dart';

part 'products_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductRepo repo;

  ProductCubit({required this.repo}) : super(ProductInitial());

  Future<void> loadProducts(String categoryId) async {
    emit(ProductLoading());
    final result = await repo.getProductsByCategoryId(categoryId);
    result.fold(
      (err) => emit(ProductError(err)),
      (products) => emit(ProductLoaded(products: products)),
    );
  }

  Future<void> searchProducts(String restaurantId, String query) async {
    emit(ProductLoading());
    final result = await repo.getAllProducts(restaurantId);
    result.fold(
      (err) => emit(ProductError(err)),
      (products) {
        final filtered = products
            .where((p) =>
                p.name.toLowerCase().contains(query.toLowerCase()) ||
                (p.description?.toLowerCase().contains(query.toLowerCase()) ??
                    false))
            .toList();
        emit(ProductLoaded(products: filtered));
      },
    );
  }
}
