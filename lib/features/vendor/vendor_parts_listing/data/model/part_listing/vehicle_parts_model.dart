import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/vehicle_parts_entity.dart';

class VehiclePartsModel extends VehiclePartsEntity {
  VehiclePartsModel({
    required String message,
    required bool status,
    required List<CategoryModel> data,
  }) : super(
          message: message,
          status: status,
          data: data,
        );

  factory VehiclePartsModel.fromJson(Map<String, dynamic> json) {
    return VehiclePartsModel(
      message: json['message'] ?? '',
      status: json['status'] ?? false,
      data:
          (json['data'] as List).map((e) => CategoryModel.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'status': status,
      'data': data.map((e) => (e as CategoryModel).toJson()).toList(),
    };
  }
}

class CategoryModel extends CategoryEntity {
  CategoryModel({
    required int id,
    required String catId,
    required String name,
    required String createdAt,
    required String updatedAt,
    required List<PartModel> subParts,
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
      subParts: (json['sub_parts'] as List)
          .map((e) => PartModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cat_id': catId,
      'name': name,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'sub_parts': subParts.map((e) => (e as PartModel).toJson()).toList(),
    };
  }
}

class PartModel extends PartEntity {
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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cat_id': catId,
      'part_name_id': partNameId,
      'name': name,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
