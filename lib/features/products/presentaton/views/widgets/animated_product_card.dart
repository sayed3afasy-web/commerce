import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../domain/enteties/product_entity.dart';
import '../../cubits/cart_cubit/cart_cubit.dart';
import '../product_details_view.dart';

class AnimatedProductCard extends StatefulWidget {
  final ProductEntity product;
  final int index;
  final void Function()? onTap;

  const AnimatedProductCard({
    super.key,
    required this.product,
    required this.index,
    this.onTap,
  });

  @override
  State<AnimatedProductCard> createState() => _AnimatedProductCardState();
}

class _AnimatedProductCardState extends State<AnimatedProductCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _offsetAnim;
  late final Animation<double> _opacityAnim;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    final curved =
        CurvedAnimation(parent: _controller, curve: Curves.easeOutQuad);
    _offsetAnim = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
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
      try {
        final item =
            state.items.firstWhere((c) => c.productId == widget.product.id);
        return item.quantity;
      } catch (_) {}
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final cartCubit = context.read<CartCubit>();

    return SlideTransition(
      position: _offsetAnim,
      child: FadeTransition(
        opacity: _opacityAnim,
        child: BlocBuilder<CartCubit, CartState>(
          builder: (context, cartState) {
            final quantity = _getQuantity(cartState);

            return InkWell(
              onTap: widget.onTap,
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 103, 83, 23),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 6,
                        offset: const Offset(0, 3)),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 35.r,
                      backgroundImage: widget.product.images.isNotEmpty
                          ? NetworkImage(widget.product.imageName!)
                          : const AssetImage('assets/images/image.png')
                              as ImageProvider,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.product.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          if (widget.product.description != null)
                            Text(
                              widget.product.description!,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 14),
                            ),
                          const SizedBox(height: 6),
                          Text(
                            "السعر: ${widget.product.basePrice} ج.م",
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        Row(
                          children: [
                            if (!widget.product.hasSize && quantity > 0)
                              IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: () {
                                  cartCubit.updateQuantity(widget.product.id!,
                                      newQty: quantity - 1);
                                },
                              ),
                            ElevatedButton(
                              onPressed: () {
                                if (widget.product.hasSize) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => BlocProvider.value(
                                        value: cartCubit,
                                        child: ProductDetailsView(
                                            product: widget.product),
                                      ),
                                    ),
                                  );
                                } else {
                                  cartCubit.addToCart(widget.product);
                                }
                              },
                              child: const Text("إضافة للسلة"),
                            ),
                          ],
                        ),
                        if (quantity > 0)
                          Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Text("الكمية: $quantity"),
                          ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
