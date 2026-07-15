import 'package:dartz/dartz.dart';

import '../../../../core/constants/selected_controller.dart';
import '../../../../core/errors/class_failure.dart';
import '../../../../core/services/database_services/restaurant_services.dart';
import '../enteties/merchent_entity.dart';

class RestaurantRepo {
  final RestaurantsServices restaurantsServices;

  RestaurantRepo({required this.restaurantsServices});

  Future<Either<Failure, List<MerchentEntity>>> getRestaurant(
      {required String rstaurantCode}) async {
    try {
      final result = await restaurantsServices.getRestaurantsByCategory(
        tableName: 'merchants',
        categoryId: SelectedIdController.merchantType!,
      );
      return right(result);
    } catch (e) {
      return left(ServerFailure(message: e.toString()));
    }
  }
}
