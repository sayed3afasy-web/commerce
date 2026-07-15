import 'dart:convert';

class CartItem {
  final String productId;
  final String productName;
  final String? sizeId;
  final String? sizeName;
  final double unitPrice;
  final int quantity;
  final String? image;
  const CartItem({
    this.image,
    required this.productId,
    required this.productName,
    this.sizeId,
    this.sizeName,
    required this.unitPrice,
    required this.quantity,
  });

  double get totalPrice => unitPrice * quantity;

  CartItem copyWith({
    String? image,
    String? productId,
    String? productName,
    String? sizeId,
    String? sizeName,
    double? unitPrice,
    int? quantity,
  }) {
    return CartItem(
      image: image,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      sizeId: sizeId ?? this.sizeId,
      sizeName: sizeName ?? this.sizeName,
      unitPrice: unitPrice ?? this.unitPrice,
      quantity: quantity ?? this.quantity,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'sizeId': sizeId,
      'sizeName': sizeName,
      'unitPrice': unitPrice,
      'quantity': quantity,
    };
  }

  static CartItem fromJson(Map<String, dynamic> json) {
    return CartItem(
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      sizeId: json['sizeId'] as String?,
      sizeName: json['sizeName'] as String?,
      unitPrice: (json['unitPrice'] as num).toDouble(),
      quantity: json['quantity'] as int,
    );
  }

  String toEncodedJson() => jsonEncode(toJson());
  static CartItem fromEncodedJson(String encoded) =>
      fromJson(jsonDecode(encoded) as Map<String, dynamic>);
}
