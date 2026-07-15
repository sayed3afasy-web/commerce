import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../domain/enteties/product_entity.dart';
import '../../../domain/enteties/product_size_entity.dart';
import '../../cubits/cart_cubit/cart_cubit.dart';

class AnimatedProductDetails extends StatefulWidget {
  final ProductEntity product;
  final int index; // لتحديد delay الانيميشن
  final CartCubit cartCubit;

  const AnimatedProductDetails({
    super.key,
    required this.product,
    required this.index,
    required this.cartCubit,
  });

  @override
  State<AnimatedProductDetails> createState() => _AnimatedProductDetailsState();
}

class _AnimatedProductDetailsState extends State<AnimatedProductDetails>
    with SingleTickerProviderStateMixin {
  ProductSizeEntity? selectedSize;
  late final AnimationController _controller;
  late final Animation<double> _opacityAnim;
  late final Animation<Offset> _offsetAnim;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    final curved = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _offsetAnim = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
        .animate(curved);
    _opacityAnim = Tween<double>(begin: 0, end: 1).animate(curved);

    // delay حسب index
    Future.delayed(Duration(milliseconds: widget.index * 100), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int _getQuantity(CartState state) {
    if (state is CartLoaded) {
      return state.items
          .where((i) =>
              i.productId == widget.product.id && i.sizeId == selectedSize?.id)
          .fold(0, (sum, i) => sum + i.quantity);
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final cartCubit = widget.cartCubit;
    final currentPrice = selectedSize?.price ?? product.basePrice;

    return SlideTransition(
      position: _offsetAnim,
      child: FadeTransition(
        opacity: _opacityAnim,
        child: Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // الصور
                SizedBox(
                  height: 200,
                  child: PageView(
                    children: [
                      if (product.imageName != null)
                        Image.network(product.imageName!, fit: BoxFit.cover),
                      ...product.images.map(
                        (url) => Image.network(url, fit: BoxFit.cover),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                // اسم + وصف
                if (product.description != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(product.description!),
                  ),
                const SizedBox(height: 12),
                // السعر الحالي
                Text(
                  "السعر: $currentPrice ج.م",
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                // اختيار المقاسات
                if (product.sizes.isNotEmpty) ...[
                  const Text("اختر المقاس:", style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: product.sizes.map((size) {
                      final isSelected = selectedSize?.id == size.id;
                      return ChoiceChip(
                        label: Text("${size.sizeName} (${size.price} ج.م)"),
                        selected: isSelected,
                        onSelected: (_) {
                          setState(() => selectedSize = size);
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                ],
                // أزرار الكمية + إضافة + Reset + عرض الكمية
                BlocBuilder<CartCubit, CartState>(
                  builder: (context, state) {
                    final quantity = _getQuantity(state);
                    return Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 8.h, horizontal: 12.w),
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 53, 51, 11),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text("x $quantity"),
                        ),
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: quantity > 0
                              ? () {
                                  cartCubit.updateQuantity(
                                    product.id!,
                                    sizeId: selectedSize?.id,
                                    newQty: quantity - 1,
                                  );
                                }
                              : null,
                        ),
                        if (selectedSize != null)
                          IconButton(
                            icon: const Icon(Icons.restart_alt),
                            onPressed: () {
                              setState(() => selectedSize = null);
                            },
                          ),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              cartCubit.addToCart(product, size: selectedSize);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text("تمت إضافة المنتج للسلة")),
                              );
                            },
                            child: Text("أضف ($currentPrice ج.م)"),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
