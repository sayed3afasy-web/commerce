import 'package:dartz/dartz.dart';

import '../../../../core/services/database_services/product_service.dart';
import '../../../../core/services/database_services/product_size_service.dart';
import '../enteties/product_entity.dart';

class ProductRepo {
  final ProductService service;
  final ProductSizeService sizeService;

  ProductRepo({
    required this.service,
    required this.sizeService,
  });

  Future<Either<String, List<ProductEntity>>> getProductsByCategoryId(
      String categoryId) async {
    try {
      final result =
          await service.getProductsByCategoryId(categoryId: categoryId);
      return right(result);
    } catch (e) {
      return left(e.toString());
    }
  }

  Future<Either<String, List<ProductEntity>>> getAllProducts(
      String restaurantId) async {
    try {
      final products = await service.getAllProducts(restaurantId);
      return Right(products);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
