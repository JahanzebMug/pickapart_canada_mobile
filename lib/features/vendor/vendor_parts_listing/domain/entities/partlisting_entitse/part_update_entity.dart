import 'package:equatable/equatable.dart';

class PartUpdateEntity extends Equatable {
  final String? status;
  final String? message;
  final PartUpdateDataEntity? data;

  const PartUpdateEntity({
    this.status,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props => [status, message, data];
}

class PartUpdateDataEntity extends Equatable {
  final int? id;
  final String? inveId;
  final String? partId;
  final String? subVenId;
  final String? vendId;
  final String? makeId;
  final String? modelId;
  final String? catId;
  final String? subCatId;
  final String? stockId;
  final String? quantity;
  final String? year; // raw JSON string from API
  final String? salePrice;
  final String? retailPrice;
  final String? description;
  final int? totalClicks;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const PartUpdateDataEntity({
    this.id,
    this.inveId,
    this.partId,
    this.subVenId,
    this.vendId,
    this.makeId,
    this.modelId,
    this.catId,
    this.subCatId,
    this.stockId,
    this.quantity,
    this.year,
    this.salePrice,
    this.retailPrice,
    this.description,
    this.totalClicks,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        inveId,
        partId,
        subVenId,
        vendId,
        makeId,
        modelId,
        catId,
        subCatId,
        stockId,
        quantity,
        year,
        salePrice,
        retailPrice,
        description,
        totalClicks,
        createdAt,
        updatedAt,
      ];
}
