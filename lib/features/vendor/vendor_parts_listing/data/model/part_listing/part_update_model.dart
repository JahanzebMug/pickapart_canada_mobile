import '../../../domain/entities/partlisting_entitse/part_update_entity.dart';

class PartUpdateModel extends PartUpdateEntity {
  const PartUpdateModel({
    String? status,
    String? message,
    PartUpdateDataModel? data,
  }) : super(status: status, message: message, data: data);

  factory PartUpdateModel.fromJson(Map<String, dynamic> json) {
    return PartUpdateModel(
      status: json['status']?.toString(),
      message: json['message']?.toString(),
      data: json['data'] != null
          ? PartUpdateDataModel.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': (data as PartUpdateDataModel?)?.toJson(),
      };
}

class PartUpdateDataModel extends PartUpdateDataEntity {
  const PartUpdateDataModel({
    int? id,
    String? inveId,
    String? partId,
    String? subVenId,
    String? vendId,
    String? makeId,
    String? modelId,
    String? catId,
    String? subCatId,
    String? stockId,
    String? quantity,
    String? year,
    String? salePrice,
    String? retailPrice,
    String? description,
    int? totalClicks,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super(
          id: id,
          inveId: inveId,
          partId: partId,
          subVenId: subVenId,
          vendId: vendId,
          makeId: makeId,
          modelId: modelId,
          catId: catId,
          subCatId: subCatId,
          stockId: stockId,
          quantity: quantity,
          year: year,
          salePrice: salePrice,
          retailPrice: retailPrice,
          description: description,
          totalClicks: totalClicks,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory PartUpdateDataModel.fromJson(Map<String, dynamic> json) {
    return PartUpdateDataModel(
      id: _parseInt(json['id']),
      inveId: json['inve_id']?.toString(),
      partId: json['part_id']?.toString(),
      subVenId: json['sub_ven_id']?.toString(),
      vendId: json['vend_id']?.toString(),
      makeId: json['make_id']?.toString(),
      modelId: json['model_id']?.toString(),
      catId: json['cat_id']?.toString(),
      subCatId: json['sub_cat_id']?.toString(),
      stockId: json['stock_id']?.toString(),
      quantity: json['quantity']?.toString(),
      year: json['year']?.toString(), // API sends a JSON string
      salePrice: json['sale_price']?.toString(),
      retailPrice: json['retail_price']?.toString(),
      description: json['description']?.toString(),
      totalClicks: _parseInt(json['totalClicks']),
      createdAt: _parseDate(json['created_at']),
      updatedAt: _parseDate(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'inve_id': inveId,
        'part_id': partId,
        'sub_ven_id': subVenId,
        'vend_id': vendId,
        'make_id': makeId,
        'model_id': modelId,
        'cat_id': catId,
        'sub_cat_id': subCatId,
        'stock_id': stockId,
        'quantity': quantity,
        'year': year,
        'sale_price': salePrice,
        'retail_price': retailPrice,
        'description': description,
        'totalClicks': totalClicks,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String(),
      };
}

/// Helpers

int? _parseInt(dynamic v) {
  if (v == null) return null;
  if (v is int) return v;
  if (v is String) return int.tryParse(v);
  return null;
}

DateTime? _parseDate(dynamic v) {
  if (v == null) return null;
  if (v is DateTime) return v;
  if (v is String && v.isNotEmpty) {
    try {
      return DateTime.parse(v);
    } catch (_) {
      return null;
    }
  }
  return null;
}
