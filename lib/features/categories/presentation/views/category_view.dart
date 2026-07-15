import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/selected_controller.dart';
import '../../../../core/services/get_it_services.dart';
import '../../../products/presentaton/cubits/cart_cubit/cart_cubit.dart';
import '../../../products/presentaton/cubits/products_cubit/products_cubit.dart';
import '../../../products/presentaton/views/products_search_view.dart';
import '../category_cubit/category_cubit.dart';
import 'widgets/category_view_body.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final productCubit = getIt<ProductCubit>();
    final cartCubit = getIt<CartCubit>();

    return MultiBlocProvider(
      providers: [
        BlocProvider<CategoryCubit>(
          create: (context) => getIt<CategoryCubit>()
            ..getCategories(SelectedIdController.merchantantId!),
        ),
        BlocProvider<ProductCubit>(
          create: (context) => productCubit,
        ),
        BlocProvider<CartCubit>(
          create: (context) => cartCubit..loadCart(),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "الاقسام",
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => MultiBlocProvider(
                      providers: [
                        BlocProvider<ProductCubit>.value(
                          value: productCubit,
                        ),
                        BlocProvider<CartCubit>.value(
                          value: cartCubit,
                        ),
                      ],
                      child: const SearchView(), // ✅ صفحة البحث
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        body: const CategoryViewBody(),
      ),
    );
  }
}
