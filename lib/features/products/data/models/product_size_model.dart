import '../../domain/enteties/product_size_entity.dart';

class ProductSizeModel extends ProductSizeEntity {
  ProductSizeModel(
      {required super.sizeName,
      required super.price,
      super.id,
      super.productId});

  factory ProductSizeModel.fromJson(Map<String, dynamic> json) {
    return ProductSizeModel(
      id: json['id'] as String,
      productId: json['product_id'] as String,
      sizeName: json['size_name'] as String,
      price: (json['price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'product_id': productId,
      'size_name': sizeName,
      'price': price,
    };
  }
}
