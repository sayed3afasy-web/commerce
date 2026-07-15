import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubits/cart_cubit/cart_cubit.dart';
import '../../cubits/products_cubit/products_cubit.dart';
import '../product_details_view.dart';
import 'animated_product_card.dart';

class ProductViewBody extends StatelessWidget {
  const ProductViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        if (state is ProductLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is ProductError) {
          return Center(child: Text(state.message));
        }
        if (state is ProductLoaded) {
          if (state.products.isEmpty) {
            return const Center(child: Text("لا توجد منتجات"));
          }

          return ListView.builder(
            padding: const EdgeInsets.only(right: 12, left: 12),
            itemCount: state.products.length,
            itemBuilder: (context, index) {
              final product = state.products[index];
              return AnimatedProductCard(
                product: product,
                index: index,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MultiBlocProvider(
                        providers: [
                          BlocProvider.value(
                              value: context.read<ProductCubit>()),
                          BlocProvider.value(value: context.read<CartCubit>()),
                        ],
                        child: ProductDetailsView(product: product),
                      ),
                    ),
                  );
                },
              );
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
