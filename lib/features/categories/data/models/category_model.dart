import '../../domain/enteties/category_entity.dart';

class CategoryModel {
  final String id;
  final String name;
  String? image;
  final String merchantId;

  CategoryModel(
      {this.image,
      required this.id,
      required this.name,
      required this.merchantId});

  factory CategoryModel.fromJson(Map<String, dynamic> data) {
    return CategoryModel(
        id: data['id'],
        name: data['name'],
        merchantId: data['merchant_id'],
        image: data['category_image']);
  }
  CategoryEntity categoryEntityFromModel() {
    return CategoryEntity(
        id: id, name: name, image: image, merchantId: merchantId);
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'merchant_id': merchantId, 'category_image': image};
  }
}
