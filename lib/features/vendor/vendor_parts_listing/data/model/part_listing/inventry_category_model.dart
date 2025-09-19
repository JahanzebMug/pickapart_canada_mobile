import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/inventory_category_entity.dart';

class InventoryCategoryModel extends InventoryCategoryEntity {
  const InventoryCategoryModel({
    required bool status,
    required List<InventoryCategoryData> data,
  }) : super(status: status, data: data);

  factory InventoryCategoryModel.fromJson(Map<String, dynamic> json) {
    return InventoryCategoryModel(
      status: json["status"] ?? false,
      data: List<InventoryCategoryData>.from(
        (json["data"] as List? ?? [])
            .map((item) => InventoryCategoryDataModel.fromJson(item)),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "data": data.map((item) {
        if (item is InventoryCategoryDataModel) {
          return item.toJson();
        } else {
          // Fallback for base type
          return {
            "id": item.id,
            "inve_id": item.inveId,
            "vend_id": item.vendId,
            "inve_class": item.inveClass,
            "created_at": item.createdAt.toIso8601String(),
            "updated_at": item.updatedAt?.toIso8601String(),
          };
        }
      }).toList(),
    };
  }
}

class InventoryCategoryDataModel extends InventoryCategoryData {
  const InventoryCategoryDataModel({
    required int id,
    required String inveId,
    required String vendId,
    required String inveClass,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) : super(
          id: id,
          inveId: inveId,
          vendId: vendId,
          inveClass: inveClass,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory InventoryCategoryDataModel.fromJson(Map<String, dynamic> json) {
    return InventoryCategoryDataModel(
      id: json["id"] ?? 0,
      inveId: json["inve_id"] ?? '',
      vendId: json["vend_id"] ?? '',
      inveClass: json["inve_class"] ?? '',
      createdAt: DateTime.tryParse(json["created_at"] ?? '') ?? DateTime.now(),
      updatedAt: json["updated_at"] != null
          ? DateTime.tryParse(json["updated_at"])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "inve_id": inveId,
      "vend_id": vendId,
      "inve_class": inveClass,
      "created_at": createdAt.toIso8601String(),
      "updated_at": updatedAt?.toIso8601String(),
    };
  }
}
