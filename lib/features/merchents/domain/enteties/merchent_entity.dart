import 'package:equatable/equatable.dart';

class MerchentEntity extends Equatable {
  final String id;
  final String name;
  final String categoryId;
  final String restaurantCode;
  final String? ownerName;
  final String phone;
  final String? imageName;
  const MerchentEntity(
      {required this.imageName,
      required this.phone,
      required this.id,
      required this.name,
      required this.categoryId,
      required this.restaurantCode,
      this.ownerName});
  MerchentEntity copyWith({required String imagePath}) {
    return MerchentEntity(
        imageName: imagePath,
        phone: phone,
        id: id,
        name: name,
        categoryId: categoryId,
        restaurantCode: restaurantCode);
  }

  @override
  List<Object?> get props =>
      [id, name, categoryId, restaurantCode, ownerName, phone, imageName];
}
