import 'product_size_entity.dart';

class ProductEntity {
  final String? id;
  final String? categoryId;
  final String name;
  final String? description;
  final double basePrice;
  String? imageName; // الصورة الأساسية (اسم الملف فقط)
  final bool hasSize; // هل المنتج له مقاسات
  final bool multipleImages; // هل له صور إضافية
  final bool? active;

  final List<String> images; // أسماء الصور الإضافية
  final List<ProductSizeEntity> sizes; // لو له مقاسات

  ProductEntity({
    this.id,
    this.categoryId,
    required this.name,
    this.description,
    required this.basePrice,
    this.imageName,
    required this.hasSize,
    required this.multipleImages,
    this.active,
    this.images = const [],
    this.sizes = const [],
  });

  ProductEntity copyWith({
    String? id,
    String? categoryId,
    String? name,
    String? description,
    double? basePrice,
    String? imageName,
    bool? hasSize,
    bool? multipleImages,
    bool? active,
    List<String>? images,
    List<ProductSizeEntity>? sizes,
  }) {
    return ProductEntity(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      description: description ?? this.description,
      basePrice: basePrice ?? this.basePrice,
      imageName: imageName ?? this.imageName,
      hasSize: hasSize ?? this.hasSize,
      multipleImages: multipleImages ?? this.multipleImages,
      active: active ?? this.active,
      images: images ?? List.from(this.images),
      sizes: sizes ?? List.from(this.sizes),
    );
  }
}
