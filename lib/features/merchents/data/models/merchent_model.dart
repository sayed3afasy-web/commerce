import '../../domain/enteties/merchent_entity.dart';

class MerchentModel {
  final String id;
  final String name;
  final String categoryId;
  String? phone;
  final String restaurantCode;
  final String ownerName;
  String? image;

  MerchentModel(
      {this.image,
      required this.id,
      required this.name,
      required this.categoryId,
      required this.phone,
      required this.restaurantCode,
      required this.ownerName});

  factory MerchentModel.fromJson(Map<String, dynamic> json) {
    return MerchentModel(
      id: json['id'],
      name: json['name'],
      categoryId: json['type_id'],
      phone: json['phone'],
      restaurantCode: json['code'],
      ownerName: json['merchant_address'],
      image: json['merchant_image'],
    );
  }
  MerchentEntity restaurantEntityFromModel() {
    return MerchentEntity(
        id: id,
        name: name,
        categoryId: categoryId,
        restaurantCode: restaurantCode,
        phone: phone!,
        ownerName: ownerName,
        imageName: image);
  }
}
