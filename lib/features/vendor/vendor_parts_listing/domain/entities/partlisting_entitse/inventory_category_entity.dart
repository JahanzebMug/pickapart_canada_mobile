import 'package:equatable/equatable.dart';

class InventoryCategoryEntity extends Equatable {
  final bool status;
  final List<InventoryCategoryData> data;

  const InventoryCategoryEntity({required this.status, required this.data});

  @override
  List<Object> get props => [status, data];
}

class InventoryCategoryData extends Equatable {
  final int id;
  final String inveId;
  final String vendId;
  final String inveClass;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const InventoryCategoryData({
    required this.id,
    required this.inveId,
    required this.vendId,
    required this.inveClass,
    required this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props =>
      [id, inveId, vendId, inveClass, createdAt, updatedAt];
}
