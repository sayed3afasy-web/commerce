import 'package:dartz/dartz.dart';

import '../../../../core/services/database_services/categories_services.dart';
import '../enteties/category_entity.dart';

class CategoryRepo {
  final CategoriesServices categoryService;

  CategoryRepo({required this.categoryService});

  Future<Either<String, List<CategoryEntity>>> getAllCategories({
    required String merchantId,
  }) async {
    try {
      final categories = await categoryService.getAllCategories(
        merchantId: merchantId,
      );
      return right(categories);
    } catch (e) {
      return left(e.toString());
    }
  }
}
