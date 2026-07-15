import 'package:flutter/material.dart';
import 'package:flutter_application_5/features/merchents/presentation/views/restaurant_view.dart'
    show RestaurantView;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/selected_controller.dart';
import '../../../../../core/widgets/custom_card.dart';
import '../../cubits/restaurant_categories_cubit/restaurant_categories_cubit.dart';

class RestaurantsCategoriesViewBody extends StatelessWidget {
  const RestaurantsCategoriesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ...
      body: BlocConsumer<RestorantCategoryCubit, RestaurantCategoriesState>(
        listener: (context, state) {
          if (state is RestaurantCategoriesFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is RestaurantCategoriesSuccess) {
            return ListView.builder(
              padding: EdgeInsets.only(top: 30.h, right: 10.w, left: 10.w),
              itemCount: state.categories.length,
              itemBuilder: (context, index) {
                final category = state.categories[index];
                return CustomCard(
                  onTap: () {
                    SelectedIdController.merchantType = category.id;
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (c) => RestaurantView(restaurantCode: ''),
                      ),
                    );
                  },
                  sectionName: category.name,
                );
              },
            );
          } else if (state is RestaurantCategoriesLoading) {
            return const Center(child: CircularProgressIndicator());
          } else {
            return SizedBox();
          }
        },
      ),
    );
  }
}
