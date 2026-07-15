import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/enteties/product_entity.dart';
import '../cubits/cart_cubit/cart_cubit.dart';
import 'cart_view.dart';
import 'widgets/animated_product_details.dart';

class ProductDetailsView extends StatelessWidget {
  final ProductEntity product;
  const ProductDetailsView({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cartCubit = context.read<CartCubit>();

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.card_travel),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: cartCubit,
                child: const CartView(),
              ),
            ),
          );
        },
      ),
      appBar: AppBar(title: Text(product.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: AnimatedProductDetails(
          product: product,
          index: 0, // بما أنه صفحة واحدة فقط
          cartCubit: cartCubit,
        ),
      ),
    );
  }
}
