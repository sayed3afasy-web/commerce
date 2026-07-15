import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/shared_pref.dart';
import '../../../domain/enteties/product_entity.dart';
import '../../../domain/enteties/product_size_entity.dart';
import '../products_cubit/cart_helper.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  @override
  Future<void> close() {
    // ✅ امسح السلة أول ما الكيوبت يتقفل
    emit(CartLoaded(items: []));
    SharedPref.pref.remove("cart");
    return super.close();
  }

  /// إضافة منتج للسلة
  void addToCart(ProductEntity product, {ProductSizeEntity? size}) {
    final currentState =
        state is CartLoaded ? state as CartLoaded : CartLoaded();

    final key = _buildKey(product.id!, size?.id);

    final newItems = List<CartItem>.from(currentState.items);

    final index = newItems.indexWhere(
      (c) => _buildKey(c.productId, c.sizeId) == key,
    );

    if (index != -1) {
      final existing = newItems[index];
      newItems[index] = existing.copyWith(quantity: existing.quantity + 1);
    } else {
      newItems.add(CartItem(
        productId: product.id!,
        productName: product.name,
        sizeId: size?.id,
        sizeName: size?.sizeName,
        unitPrice: size?.price ?? product.basePrice,
        quantity: 1,
        image: product.imageName,
      ));
    }

    emit(CartLoaded(items: newItems, restaurantId: currentState.restaurantId));
    _saveToPref(newItems, currentState.restaurantId);
  }

  /// تحديث الكمية
  void updateQuantity(String productId, {String? sizeId, required int newQty}) {
    if (state is! CartLoaded) return;
    final s = state as CartLoaded;

    final newItems = List<CartItem>.from(s.items);

    final index = newItems.indexWhere(
      (c) => _buildKey(c.productId, c.sizeId) == _buildKey(productId, sizeId),
    );

    if (index != -1) {
      if (newQty <= 0) {
        newItems.removeAt(index);
      } else {
        newItems[index] = newItems[index].copyWith(quantity: newQty);
      }
    }

    emit(s.copyWith(items: newItems));
    _saveToPref(newItems, s.restaurantId);
  }

  /// حذف عنصر
  void removeFromCart(String productId, {String? sizeId}) {
    updateQuantity(productId, sizeId: sizeId, newQty: 0);
  }

  /// تفريغ السلة
  void clearCart() {
    emit(CartLoaded(items: []));
    SharedPref.pref.remove("cart");
  }

  /// تحميل من SharedPref
  Future<void> loadCart() async {
    final str = SharedPref.pref.getString("cart");
    if (str == null) {
      emit(CartLoaded(items: []));
      return;
    }
    final data = jsonDecode(str) as Map<String, dynamic>;
    emit(CartLoaded.fromJson(data));
  }

  /// Helpers
  String _buildKey(String productId, [String? sizeId]) =>
      sizeId == null || sizeId.isEmpty ? productId : '$productId|$sizeId';

  Future<void> _saveToPref(List<CartItem> items, String? restaurantId) async {
    final jsonStr = jsonEncode(
        CartLoaded(items: items, restaurantId: restaurantId).toJson());
    await SharedPref.pref.setString("cart", jsonStr);
  }
}
