import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/get_it_services.dart';
import '../merchent_cubit/merchentnt_cubit.dart';
import 'widgets/restaurant_view_body.dart';

class RestaurantView extends StatelessWidget {
  const RestaurantView({super.key, required this.restaurantCode});
  final String restaurantCode;
  @override
  Widget build(BuildContext context) {
    return BlocProvider<RestaurantsCubit>(
      create: (context) => getIt<RestaurantsCubit>()
        ..getRestaurant(rstaurantCode: restaurantCode),
      child: Scaffold(
        appBar: AppBar(
          title: Text('المحلات'),
          centerTitle: true,
        ),
        body: RestaurantViewBody(),
      ),
    );
  }
}
