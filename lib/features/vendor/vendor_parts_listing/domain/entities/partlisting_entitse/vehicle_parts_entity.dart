class VehiclePartsEntity {
  final String message;
  final bool status;
  final List<CategoryEntity> data;

  VehiclePartsEntity({
    required this.message,
    required this.status,
    required this.data,
  });
}

class CategoryEntity {
  final int id;
  final String catId;
  final String name;
  final String createdAt;
  final String updatedAt;
  final List<PartEntity> subParts;

  CategoryEntity({
    required this.id,
    required this.catId,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.subParts,
  });
}

class PartEntity {
  final int id;
  final String catId;
  final String partNameId;
  final String name;
  final String createdAt;
  final String updatedAt;

  PartEntity({
    required this.id,
    required this.catId,
    required this.partNameId,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });
}
