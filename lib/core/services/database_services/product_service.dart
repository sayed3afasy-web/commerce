import '../../../features/products/domain/enteties/product_entity.dart';

abstract class ProductService {
  Future<List<ProductEntity>> getProductsByCategoryId(
      {required String? categoryId});
  Future<List<ProductEntity>> getAllProducts(String restaurantId); // ✅ جديدة
}
