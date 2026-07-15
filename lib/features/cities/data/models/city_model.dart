import '../../domain/enteties/city_entity.dart';

class CityModel {
  final String id;
  final String name;
  CityModel({
    required this.id,
    required this.name,
  });
  factory CityModel.fromJson(Map<String, dynamic> data) {
    return CityModel(
      id: data['id'],
      name: data['name'],
    );
  }
  CityEntity cityEntityFromModel() {
    return CityEntity(
      id: id,
      name: name,
    );
  }
}

/*ProductModel(
      {required this.id,
      required this.title,
      required this.image,
      required this.subTitle,
      required this.price,
      required this.categoryType});
  factory ProductModel.fromJson(Map<String, dynamic> data) {
    return ProductModel(
        id: data['id'],
        title: data['title'],
        image: data['image'],
        subTitle: data['sub_title'],
        price: data['price'],
        categoryType: data['category']);
  }
  ProductEntity productEntityFromModel() {
    return ProductEntity(
        id: id,
        title: title,
        image: image,
        subTitle: subTitle,
        price: price,
        categoryType: categoryType);
  }
}*/
