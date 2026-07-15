import 'package:flutter/material.dart';
import 'package:flutter_application_5/features/products/presentaton/cubits/cart_cubit/cart_cubit.dart';
import 'package:flutter_application_5/features/products/presentaton/cubits/products_cubit/products_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/selected_controller.dart';
import '../../../../products/presentaton/views/product_view.dart';
import '../../category_cubit/category_cubit.dart';
import 'animated_category_card.dart';

class CategoryViewBody extends StatelessWidget {
  const CategoryViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProductCubit>();
    final cartCubit = context.read<CartCubit>();

    return BlocBuilder<CategoryCubit, CategoryState>(
      builder: (context, state) {
        if (state is CategoryLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is CategoryLoaded) {
          final categories = state.categories;
          if (categories.isEmpty) {
            return const Center(child: Text("لا توجد أقسام بعد"));
          }
          return ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return AnimatedCategoryCard(
                index: index,
                title: category.name,
                imageUrl: category.image,
                onTap: () {
                  SelectedIdController.categoryId = category.id;
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => MultiBlocProvider(
                        providers: [
                          BlocProvider<ProductCubit>.value(
                            value: cubit
                              ..loadProducts(SelectedIdController.categoryId!),
                          ),
                          BlocProvider<CartCubit>.value(value: cartCubit),
                        ],
                        child: const ProductView(),
                      ),
                    ),
                  );
                },
              );
            },
          );
        } else if (state is CategoryError) {
          return Center(child: Text("خطأ: ${state.message}"));
        }
        return const SizedBox.shrink();
      },
    );
  }
}
