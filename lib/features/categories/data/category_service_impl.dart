import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/database_services/categories_services.dart';
import '../../../core/services/storage_services/storage_services.dart';
import '../domain/enteties/category_entity.dart';
import 'models/category_model.dart';

class CategoryServiceImpl extends CategoriesServices {
  final StorageServices storageServices;
  final Supabase supabase = Supabase.instance;
  CategoryServiceImpl({required this.storageServices});

  @override
  Future<List<CategoryEntity>> getAllCategories(
      {required String merchantId}) async {
    late List<CategoryEntity> categories;
    try {
      var result = await supabase.client
          .from('categories')
          .select()
          .eq('merchant_id', merchantId);

      categories = result.map((e) {
        CategoryModel categoryModel = CategoryModel.fromJson(e);
        if (categoryModel.image != null) {
          categoryModel.image = supabase.client.storage
              .from('categories_images')
              .getPublicUrl('images/${categoryModel.image}');
        }
        return categoryModel.categoryEntityFromModel();
      }).toList();

      return (categories);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
