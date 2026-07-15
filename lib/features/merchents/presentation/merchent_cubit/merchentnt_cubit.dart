import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/enteties/merchent_entity.dart';
import '../../domain/repos/restaurant_repo.dart';

part 'merchent_state.dart';

class RestaurantsCubit extends Cubit<RestaurantState> {
  final RestaurantRepo restaurantRepo;

  RestaurantsCubit({required this.restaurantRepo}) : super(RestaurantInitial());

  Future<void> getRestaurant({required String rstaurantCode}) async {
    emit(RestaurantLoading());
    final result =
        await restaurantRepo.getRestaurant(rstaurantCode: rstaurantCode);
    result.fold((e) {
      emit(RestaurantFailure(e.message));
    }, (r) {
      emit(RestaurantSuccess(merchants: r));
    });
  }
}
