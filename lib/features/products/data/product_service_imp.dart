import 'package:flutter_application_5/features/products/data/models/product_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/database_services/product_service.dart';
import '../../../core/services/database_services/product_size_service.dart';
import '../../../core/services/storage_services/storage_services.dart';
import '../domain/enteties/product_entity.dart';
import '../domain/enteties/product_size_entity.dart';

class ProductServiceImpl extends ProductService {
  Supabase client = Supabase.instance;
  final ProductSizeService sizeService;
  final StorageServices storageServices;
  ProductServiceImpl({
    required this.sizeService,
    required this.storageServices,
  });

  @override
  Future<List<ProductEntity>> getProductsByCategoryId({
    required String? categoryId,
  }) async {
    final response = await client.client
        .from('products')
        .select('''
      id,
      category_id,
      name,
      description,
      base_price,
      image_name,
      has_size,
      multiple_images,
      active,
      product_images(image_name),
      product_sizes(id, size_name, price , product_id)
    ''')
        .eq('category_id', categoryId!)
        .eq('active', true);

    return (response as List<dynamic>).map((json) {
      final images =
          (json['product_images'] as List<dynamic>?)
              ?.map(
                (e) => storageServices.getPublicUrl(
                  bucketName: 'products',
                  imageName: '${e['image_name']}',
                ),
              )
              .toList() ??
          [];

      final sizes =
          (json['product_sizes'] as List<dynamic>?)
              ?.map((e) => ProductSizeEntity.fromJson(e))
              .toList() ??
          [];

      return ProductEntity(
        id: json['id'] as String,
        categoryId: json['category_id'] as String?,
        name: json['name'] as String,
        description: json['description'] as String?,
        basePrice: (json['base_price'] as num).toDouble(),
        imageName: storageServices.getPublicUrl(
          bucketName: 'products',
          imageName: '${json['image_name']}',
        ),
        hasSize: json['has_size'] as bool,
        multipleImages: json['multiple_images'] as bool,
        active: json['active'] as bool,
        images: images,
        sizes: sizes,
      );
    }).toList();
  }

  @override
  Future<List<ProductEntity>> getAllProducts(String restaurantId) async {
    final res = await client.client
        .from("products")
        .select("*, product_sizes(*), product_images(*)")
        .eq("merchant_id", restaurantId); // ✅ حسب المطعم
    return (res as List).map((e) {
      ProductModel productModel = ProductModel.fromJson(e);
      productModel.imageName = storageServices.getPublicUrl(
        bucketName: 'products',
        imageName: productModel.imageName!,
      );
      return productModel.productEntityFromModel();
    }).toList();
  }
}
