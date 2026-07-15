import 'package:flutter/material.dart';
import 'package:flutter_application_5/core/constants/selected_controller.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/theme_controller.dart';
import '../../../../core/services/get_it_services.dart';
import '../cubits/cities_cubit/cities_cubit.dart';
import 'widgets/home_view_body.dart';

class CitiesView extends StatefulWidget {
  final ThemeController themeController;
  const CitiesView({super.key, required this.themeController});

  @override
  State<CitiesView> createState() => _CitiesViewState();
}

class _CitiesViewState extends State<CitiesView> {
  TextEditingController controller = TextEditingController();
  @override
  void initState() {
    SelectedIdController.clear();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("المدن"),
        actions: [
          Text('تغيير الوضع'),
          IconButton(
            iconSize: 30,
            onPressed: () {
              widget.themeController.toggleTheme();
            },
            icon: const Icon(Icons.invert_colors),
          ),
        ],
      ),
      body: BlocProvider<CitiesCubit>(
        create: (context) => getIt<CitiesCubit>(),
        child: CitiesViewBody(),
      ),
    );
  }
}
