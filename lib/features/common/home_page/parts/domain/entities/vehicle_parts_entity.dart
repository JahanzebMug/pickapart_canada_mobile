class VehiclePartsEntity {
  final String message;
  final bool status;
  final List<Category> data;

  VehiclePartsEntity({
    required this.message,
    required this.status,
    required this.data,
  });
}

class Category {
  final int id;
  final String catId;
  final String name;
  final String createdAt;
  final String updatedAt;
  final List<Part> subParts;

  Category({
    required this.id,
    required this.catId,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.subParts,
  });
}

class Part {
  final int id;
  final String catId;
  final String partNameId;
  final String name;
  final String createdAt;
  final String updatedAt;

  Part({
    required this.id,
    required this.catId,
    required this.partNameId,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });
}
