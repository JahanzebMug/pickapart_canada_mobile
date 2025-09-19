import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/add_part_entity.dart';

class AddPartModel extends AddPartEntity {
  const AddPartModel({
    required String status,
    required String message,
    required AddPartDataModel data,
  }) : super(
          status: status,
          message: message,
          data: data,
        );

  factory AddPartModel.fromJson(Map<String, dynamic> json) {
    return AddPartModel(
      status: json['status'] as String,
      message: json['message'] as String,
      data: AddPartDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': (data as AddPartDataModel).toJson(),
    };
  }
}

class AddPartDataModel extends AddPartDataEntity {
  const AddPartDataModel({
    required String partId,
    required String vendId,
    required String subVenId,
    required String inveId,
    required String makeId,
    required String modelId,
    required String catId,
    required String subCatId,
    required String year,
    required String description,
    required String salePrice,
    required String retailPrice,
    required DateTime updatedAt,
    required DateTime createdAt,
    required int id,
  }) : super(
          partId: partId,
          vendId: vendId,
          subVenId: subVenId,
          inveId: inveId,
          makeId: makeId,
          modelId: modelId,
          catId: catId,
          subCatId: subCatId,
          year: year,
          description: description,
          salePrice: salePrice,
          retailPrice: retailPrice,
          updatedAt: updatedAt,
          createdAt: createdAt,
          id: id,
        );

  factory AddPartDataModel.fromJson(Map<String, dynamic> json) {
    return AddPartDataModel(
      partId: json['part_id'] ?? "",
      vendId: json['vend_id'] ?? "",
      subVenId: json['sub_ven_id'] ?? "",
      inveId: json['inve_id'] ?? "",
      makeId: json['make_id'] ?? "",
      modelId: json['model_id'] ?? "",
      catId: json['cat_id'] ?? "",
      subCatId: json['sub_cat_id'] ?? "",
      year: json['year'] ?? "",
      description: json['description'] ?? "",
      salePrice: json['sale_price'] ?? "",
      retailPrice: json['retail_price'] ?? "",
      updatedAt: DateTime.parse(json['updated_at'] ?? ""),
      createdAt: DateTime.parse(json['created_at'] ?? ""),
      id: json['id'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'part_id': partId,
      'vend_id': vendId,
      'sub_ven_id': subVenId,
      'inve_id': inveId,
      'make_id': makeId,
      'model_id': modelId,
      'cat_id': catId,
      'sub_cat_id': subCatId,
      'year': year,
      'description': description,
      'sale_price': salePrice,
      'retail_price': retailPrice,
      'updated_at': updatedAt.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'id': id,
    };
  }
}
