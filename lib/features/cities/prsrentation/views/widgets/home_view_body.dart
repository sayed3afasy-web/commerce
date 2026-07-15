import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/selected_controller.dart';
import '../../../../../core/services/shared_pref.dart';
import '../../../../../core/widgets/custom_card.dart';
import '../../../../merchants_types/presentation/cubits/restaurant_categories_cubit/restaurant_categories_cubit.dart';
import '../../../../merchants_types/presentation/views/restaurants_categories_view.dart';
import '../../cubits/cities_cubit/cities_cubit.dart';

class CitiesViewBody extends StatefulWidget {
  const CitiesViewBody({super.key});

  @override
  State<CitiesViewBody> createState() => _CitiesViewBodyState();
}

class _CitiesViewBodyState extends State<CitiesViewBody> {
  final nameController = TextEditingController(); // أو أي اسم جدول

  @override
  void initState() {
    super.initState();

    context.read<CitiesCubit>().fetchCities();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ...
      body: BlocConsumer<CitiesCubit, CitiesState>(
        listener: (context, state) {
          if (state is CitiesFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is CitiesSuccess) {
            SharedPref.pref.remove("cart");
            return ListView.builder(
              padding: EdgeInsets.only(top: 50.h, right: 10.w, left: 10.w),
              itemCount: state.citiies.length,
              itemBuilder: (context, index) {
                final city = state.citiies[index];
                nameController.text = city.name;
                SelectedIdController.cityId = city.id;
                return CustomCard(
                  onTap: () {
                    SelectedIdController.cityId = city.id;
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (context) {
                      return RestaurantsCategoriesView();
                    }));
                  },
                  sectionName: city.name,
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

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }
}
