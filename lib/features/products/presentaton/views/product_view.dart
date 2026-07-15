import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/cart_cubit/cart_cubit.dart';
import 'cart_view.dart';
import 'widgets/product_view_body.dart';

class ProductView extends StatelessWidget {
  const ProductView({super.key});

  @override
  Widget build(BuildContext context) {
    final cartCubit = context.read<CartCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text("المنتجات")),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.card_travel),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (ctx) => BlocProvider<CartCubit>.value(
                value: cartCubit,
                child: const CartView(),
              ),
            ),
          );
        },
      ),
      body: const ProductViewBody(),
    );
  }
}
