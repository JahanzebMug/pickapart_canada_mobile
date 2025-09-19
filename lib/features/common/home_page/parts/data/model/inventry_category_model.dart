import 'package:picksapart/features/common/home_page/parts/domain/entities/inventory_category_entity.dart';

class InventoryCategoryModel extends InventoryCategoryEntity {
  const InventoryCategoryModel({
    required bool status,
    required String message,
    required List<InventoryItemModel> data,
  }) : super(
          status: status,
          message: message,
          data: data,
        );

  factory InventoryCategoryModel.fromJson(Map<String, dynamic> json) {
    return InventoryCategoryModel(
      status: json['status'],
      message: json['message'],
      data: (json['data'] as List)
          .map((item) => InventoryItemModel.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data':
          data.map((item) => (item as InventoryItemModel).toJson()).toList(),
    };
  }
}

class InventoryItemModel extends InventoryItemEntity {
  const InventoryItemModel({
    required int id,
    required String name,
    required String inveTypeId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super(
          id: id,
          name: name,
          inveTypeId: inveTypeId,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory InventoryItemModel.fromJson(Map<String, dynamic> json) {
    return InventoryItemModel(
      id: json['id'],
      name: json['name'],
      inveTypeId: json['inve_type_id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'inve_type_id': inveTypeId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
