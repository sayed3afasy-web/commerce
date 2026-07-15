class ProductSizeEntity {
  final String? id;
  final String? productId;
  late String sizeName;
  late double price;

  ProductSizeEntity({
    this.id,
    this.productId,
    required this.sizeName,
    required this.price,
  });
  factory ProductSizeEntity.fromJson(Map<String, dynamic> data) {
    return ProductSizeEntity(
        id: data['id'],
        productId: data['product_id'],
        sizeName: data['size_name'],
        price: data['price']);
  }
  ProductSizeEntity copyWith({
    String? id,
    String? productId,
    String? sizeName,
    double? price,
  }) {
    return ProductSizeEntity(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      sizeName: sizeName ?? this.sizeName,
      price: price ?? this.price,
    );
  }
}
