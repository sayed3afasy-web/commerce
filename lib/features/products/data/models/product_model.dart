import '../../domain/enteties/product_entity.dart';
import 'product_size_model.dart';

class ProductModel extends ProductEntity {
  ProductModel({
    required super.id,
    super.categoryId,
    required super.name,
    super.description,
    required super.basePrice,
    required super.imageName,
    required super.hasSize,
    required super.multipleImages,
    super.active,
    super.images = const [],
    super.sizes = const [],
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final images = (json['product_images'] as List<dynamic>?)
            ?.map((e) => e['image_name'] as String)
            .toList() ??
        [];

    final sizes = (json['product_sizes'] as List<dynamic>?)
            ?.map((e) => ProductSizeModel.fromJson(e))
            .toList() ??
        [];

    return ProductModel(
      id: json['id'] as String,
      categoryId: json['category_id'] as String?,
      name: json['name'] as String,
      description: json['description'] as String?,
      basePrice: (json['base_price'] as num).toDouble(),
      imageName: json['image_name'] as String,
      hasSize: json['has_size'] as bool,
      multipleImages: json['multiple_images'] as bool,
      active: json['active'] as bool,
      images: images,
      sizes: sizes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category_id': categoryId,
      'name': name,
      'description': description,
      'base_price': basePrice,
      'image_name': imageName,
      'has_size': hasSize,
      'multiple_images': multipleImages,
      'active': active,
      'images': images,
      'sizes': sizes.map((e) => (e as ProductSizeModel).toJson()).toList(),
    };
  }

  ProductEntity productEntityFromModel() {
    return ProductEntity(
      id: id,
      categoryId: categoryId,
      name: name,
      description: description,
      basePrice: basePrice,
      imageName: imageName,
      hasSize: hasSize,
      multipleImages: multipleImages,
      active: active,
      images: images,
      sizes: sizes.map((s) => s.copyWith()).toList(),
    );
  }
}
