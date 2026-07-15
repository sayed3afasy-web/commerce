import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/selected_controller.dart';
import '../../../../core/services/get_it_services.dart';
import '../cubits/restaurant_categories_cubit/restaurant_categories_cubit.dart';
import 'widgets/restaurants_categories_view_body.dart';

class RestaurantsCategoriesView extends StatelessWidget {
  const RestaurantsCategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("الخدمات"),
          centerTitle: true,
        ),
        body: BlocProvider<RestorantCategoryCubit>(
          create: (context) => getIt<RestorantCategoryCubit>()
            ..fetchCategories(cityId: SelectedIdController.cityId!),
          child: RestaurantsCategoriesViewBody(),
        ));
  }
}
