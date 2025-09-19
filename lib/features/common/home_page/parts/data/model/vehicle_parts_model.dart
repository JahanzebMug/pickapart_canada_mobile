import 'package:picksapart/features/common/home_page/parts/domain/entities/vehicle_parts_entity.dart';

class VehiclePartsModel extends VehiclePartsEntity {
  VehiclePartsModel({
    required String message,
    required bool status,
    required List<Category> data,
  }) : super(
          message: message,
          status: status,
          data: data,
        );

  factory VehiclePartsModel.fromJson(Map<String, dynamic> json) {
    return VehiclePartsModel(
      message: json['message'],
      status: json['status'],
      data: (json['data'] as List<dynamic>)
          .map((e) => CategoryModel.fromJson(e))
          .toList(),
    );
  }
}

class CategoryModel extends Category {
  CategoryModel({
    required int id,
    required String catId,
    required String name,
    required String createdAt,
    required String updatedAt,
    required List<Part> subParts,
  }) : super(
          id: id,
          catId: catId,
          name: name,
          createdAt: createdAt,
          updatedAt: updatedAt,
          subParts: subParts,
        );

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      catId: json['cat_id'],
      name: json['name'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      subParts: (json['sub_parts'] as List<dynamic>)
          .map((e) => PartModel.fromJson(e))
          .toList(),
    );
  }
}

class PartModel extends Part {
  PartModel({
    required int id,
    required String catId,
    required String partNameId,
    required String name,
    required String createdAt,
    required String updatedAt,
  }) : super(
          id: id,
          catId: catId,
          partNameId: partNameId,
          name: name,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory PartModel.fromJson(Map<String, dynamic> json) {
    return PartModel(
      id: json['id'],
      catId: json['cat_id'],
      partNameId: json['part_name_id'],
      name: json['name'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
