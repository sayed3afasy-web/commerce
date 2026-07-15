import 'package:flutter/material.dart';
import 'package:flutter_application_5/features/products/presentaton/cubits/cart_cubit/cart_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/selected_controller.dart';
import '../cubits/products_cubit/products_cubit.dart';
import 'product_details_view.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProductCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text("بحث عن منتج")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: "ابحث باسم المنتج...",
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                cubit.searchProducts(
                    SelectedIdController.merchantantId!, value);
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<ProductCubit, ProductState>(
              builder: (context, state) {
                if (state is ProductLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ProductLoaded) {
                  if (state.products.isEmpty) {
                    return const Center(child: Text("لا يوجد منتجات"));
                  }
                  return ListView.builder(
                    itemCount: state.products.length,
                    itemBuilder: (context, index) {
                      final product = state.products[index];
                      return ListTile(
                        title: Text(product.name),
                        subtitle: Text(product.description ?? ""),
                        leading: product.imageName!.isNotEmpty
                            ? Image.network(product.imageName!, width: 40)
                            : const Icon(Icons.image_not_supported),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BlocProvider<CartCubit>.value(
                                value: context.read<CartCubit>(),
                                child: ProductDetailsView(product: product),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }
}
