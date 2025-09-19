import 'package:equatable/equatable.dart';

class AddPartEntity extends Equatable {
  final String status;
  final String message;
  final AddPartDataEntity data;

  const AddPartEntity({
    required this.status,
    required this.message,
    required this.data,
  });

  @override
  List<Object?> get props => [status, message, data];
}

class AddPartDataEntity extends Equatable {
  final String partId;
  final String vendId;
  final String subVenId;
  final String inveId;
  final String makeId;
  final String modelId;
  final String catId;
  final String subCatId;

  final String year;
  final String description;
  final String salePrice;
  final String retailPrice;
  final DateTime updatedAt;
  final DateTime createdAt;
  final int id;

  const AddPartDataEntity({
    required this.partId,
    required this.vendId,
    required this.subVenId,
    required this.inveId,
    required this.makeId,
    required this.modelId,
    required this.catId,
    required this.subCatId,
    required this.year,
    required this.description,
    required this.salePrice,
    required this.retailPrice,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  @override
  List<Object?> get props => [
        partId,
        vendId,
        subVenId,
        inveId,
        makeId,
        modelId,
        catId,
        subCatId,
        year,
        description,
        salePrice,
        retailPrice,
        updatedAt,
        createdAt,
        id,
      ];
}
