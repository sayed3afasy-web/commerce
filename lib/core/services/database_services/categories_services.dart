import '../../../features/categories/domain/enteties/category_entity.dart';

abstract class CategoriesServices {
  Future<List<CategoryEntity>> getAllCategories({required String merchantId});
}
