import 'package:equatable/equatable.dart';

class InventoryCategoryEntity extends Equatable {
  final bool status;
  final String message;
  final List<InventoryItemEntity> data;

  const InventoryCategoryEntity({
    required this.status,
    required this.message,
    required this.data,
  });

  @override
  List<Object> get props => [status, message, data];
}

class InventoryItemEntity extends Equatable {
  final int id;
  final String name;
  final String inveTypeId;
  final DateTime createdAt;
  final DateTime updatedAt;

  const InventoryItemEntity({
    required this.id,
    required this.name,
    required this.inveTypeId,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object> get props => [id, name, inveTypeId, createdAt, updatedAt];
}
