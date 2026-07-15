class ProductImageEntity {
  final String id;
  final String productId;
  final String imageName;

  const ProductImageEntity({
    required this.id,
    required this.productId,
    required this.imageName,
  });

  ProductImageEntity copyWith({
    String? id,
    String? productId,
    String? imageName,
  }) {
    return ProductImageEntity(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      imageName: imageName ?? this.imageName,
    );
  }
}
