// import 'package:equatable/equatable.dart';

// class VehicleModelEntity extends Equatable {
//   final String message;
//   final bool status;
//   final List<Data> data;

//   const VehicleModelEntity({
//     required this.message,
//     required this.status,
//     required this.data,
//   });

//   @override
//   List<Object?> get props => [message, status, data];
// }

// class Data extends Equatable {
//   final int id;
//   final String makeId;
//   final String name;
//   final String createdAt;
//   final String updatedAt;
//   final List<Model> model;

//   const Data({
//     required this.id,
//     required this.makeId,
//     required this.name,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.model,
//   });

//   @override
//   List<Object?> get props => [id, makeId, name, createdAt, updatedAt, model];
// }

// class Model extends Equatable {
//   final int id;
//   final String modelId;
//   final String makeId;
//   final String name;
//   final String createdAt;
//   final String updatedAt;

//   const Model({
//     required this.id,
//     required this.modelId,
//     required this.makeId,
//     required this.name,
//     required this.createdAt,
//     required this.updatedAt,
//   });

//   @override
//   List<Object?> get props => [id, modelId, makeId, name, createdAt, updatedAt];
// }

// vehicle_make_model_entity.dart
import 'package:equatable/equatable.dart';

class VehicleModelEntity extends Equatable {
  final String message;
  final bool status;
  final List<Data> data;

  const VehicleModelEntity({
    required this.message,
    required this.status,
    required this.data,
  });

  factory VehicleModelEntity.fromJson(Map<String, dynamic> json) {
    final rawList = (json['data'] as List?) ?? const [];
    return VehicleModelEntity(
      message: (json['message'] ?? '').toString(),
      status: (json['status'] ?? false) == true,
      data: rawList
          .map((item) => Data.fromJson((item as Map).cast<String, dynamic>()))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'message': message,
        'status': status,
        'data': data.map((d) => d.toJson()).toList(),
      };

  @override
  List<Object?> get props => [message, status, data];
}

class Data extends Equatable {
  final int id;
  final String makeId;
  final String name;
  final String createdAt;
  final String updatedAt;
  final List<Model> model;

  const Data({
    required this.id,
    required this.makeId,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.model,
  });

  /// Supports BOTH camelCase (makeId) and snake_case (make_id) for safety.
  factory Data.fromJson(Map<String, dynamic> json) {
    final models = (json['model'] as List?)
            ?.map((e) => Model.fromJson((e as Map).cast<String, dynamic>()))
            .toList() ??
        <Model>[];

    return Data(
      id: _asInt(json['id']),
      makeId: (json['makeId'] ?? json['make_id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      createdAt: (json['createdAt'] ?? json['created_at'] ?? '').toString(),
      updatedAt: (json['updatedAt'] ?? json['updated_at'] ?? '').toString(),
      model: models,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'makeId': makeId,
        'name': name,
        'createdAt': createdAt,
        'updatedAt': updatedAt,
        'model': model.map((m) => m.toJson()).toList(),
      };

  @override
  List<Object?> get props => [id, makeId, name, createdAt, updatedAt, model];
}

class Model extends Equatable {
  final int id;
  final String modelId;
  final String makeId;
  final String name;
  final String createdAt;
  final String updatedAt;

  const Model({
    required this.id,
    required this.modelId,
    required this.makeId,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Supports BOTH camelCase (modelId/makeId) and snake_case (model_id/make_id).
  factory Model.fromJson(Map<String, dynamic> json) {
    return Model(
      id: _asInt(json['id']),
      modelId: (json['modelId'] ?? json['model_id'] ?? '').toString(),
      makeId: (json['makeId'] ?? json['make_id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      createdAt: (json['createdAt'] ?? json['created_at'] ?? '').toString(),
      updatedAt: (json['updatedAt'] ?? json['updated_at'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'modelId': modelId,
        'makeId': makeId,
        'name': name,
        'createdAt': createdAt,
        'updatedAt': updatedAt,
      };

  @override
  List<Object?> get props => [id, modelId, makeId, name, createdAt, updatedAt];
}

/// Safe int parsing for cases where API might send "1" or 1.
int _asInt(dynamic v) {
  if (v is int) return v;
  if (v is String) return int.tryParse(v) ?? 0;
  return 0;
}
