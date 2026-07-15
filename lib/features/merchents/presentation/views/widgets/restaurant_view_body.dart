import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/selected_controller.dart';
import '../../../../categories/presentation/views/category_view.dart';
import '../../merchent_cubit/merchentnt_cubit.dart';
import 'animated_card.dart';

class RestaurantViewBody extends StatelessWidget {
  const RestaurantViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RestaurantsCubit, RestaurantState>(
      builder: (context, state) {
        if (state is RestaurantFailure) {
          return Center(child: Text(state.message));
        }
        if (state is RestaurantLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is RestaurantSuccess) {
          final merchants = state.merchants;
          return ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
            itemCount: merchants.length,
            itemBuilder: (context, index) {
              final merchant = merchants[index];
              return AnimatedCard(
                index: index,
                child: InkWell(
                  onTap: () {
                    SelectedIdController.merchantantId = merchant.id;
                    SelectedIdController.merchantPhone = merchant.phone;
                    Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => CategoryView()));
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: 12.h),
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 62, 52, 20),
                      borderRadius: BorderRadius.circular(20.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 50.r,
                          backgroundImage: merchant.imageName != null
                              ? NetworkImage(merchant.imageName!)
                              : const AssetImage('assets/images/gallery.png')
                                  as ImageProvider,
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                merchant.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              SizedBox(height: 6.h),
                              Text(
                                merchant.phone,
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 14),
                              ),
                              SizedBox(height: 6.h),
                              Text(
                                merchant.ownerName ?? 'No name',
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_forward_ios, size: 16),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        }
        return const SizedBox();
      },
    );
  }
}
