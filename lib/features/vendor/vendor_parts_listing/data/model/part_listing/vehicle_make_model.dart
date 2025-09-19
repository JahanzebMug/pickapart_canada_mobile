// import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/vehicle_make_model_entity.dart';

// class VehicleMakeModel extends VehicleModelEntity {
//   final String responseMessage;
//   final bool isSuccess;
//   final List<DataResponse> vehicleData;

//   const VehicleMakeModel({
//     required String message,
//     required bool status,
//     required List<Data> data,
//     required this.responseMessage,
//     required this.isSuccess,
//     required this.vehicleData,
//   }) : super(message: message, status: status, data: data);

//   factory VehicleMakeModel.fromJson(Map<String, dynamic> json) {
//     return VehicleMakeModel(
//       message: json['message'] ?? '',
//       status: json['status'] ?? false, // Default to false if 'status' is null
//       data: (json['data'] as List?)
//               ?.map((item) => DataResponse.fromJson(item))
//               .toList() ??
//           [], // Default to empty list if 'data' is null
//       responseMessage: json['responseMessage'] ?? '', // Default to empty string
//       isSuccess:
//           json['isSuccess'] ?? false, // Default to false if 'isSuccess' is null
//       vehicleData: (json['vehicleData'] as List?)
//               ?.map((item) => DataResponse.fromJson(item))
//               .toList() ??
//           [], // Default to empty list if 'vehicleData' is null
//     );
//   }

//   @override
//   Map<String, dynamic> toJson() {
//     return {
//       'message': message,
//       'status': status,
//       'data': data,
//       'responseMessage': responseMessage,
//       'isSuccess': isSuccess,
//       'vehicleData': vehicleData.map((item) => item.toJson()).toList(),
//     };
//   }

//   @override
//   List<Object?> get props => [
//         responseMessage,
//         isSuccess,
//         vehicleData,
//         message,
//         status,
//         data,
//       ];
// }

// class DataResponse extends Data {
//   final String customField; // Example of an additional field

//   const DataResponse({
//     required int id,
//     required String makeId,
//     required String name,
//     required String createdAt,
//     required String updatedAt,
//     required List<ModelResponse> model,
//     required this.customField,
//   }) : super(
//           id: id,
//           makeId: makeId,
//           name: name,
//           createdAt: createdAt,
//           updatedAt: updatedAt,
//           model: model,
//         );

//   factory DataResponse.fromJson(Map<String, dynamic> json) {
//     return DataResponse(
//       id: json['id'] ?? 0, // Default to 0 if 'id' is null
//       makeId:
//           json['make_id'] ?? '', // Default to empty string if 'make_id' is null
//       name: json['name'] ?? '', // Default to empty string if 'name' is null
//       createdAt: json['created_at'] ??
//           '', // Default to empty string if 'created_at' is null
//       updatedAt: json['updated_at'] ??
//           '', // Default to empty string if 'updated_at' is null
//       model: (json['model'] as List?)
//               ?.map((item) => ModelResponse.fromJson(item))
//               .toList() ??
//           [], // Default to empty list if 'model' is null
//       customField: json['customField'] ??
//           '', // Default to empty string if 'customField' is null
//     );
//   }

//   @override
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'makeId': makeId,
//       'name': name,
//       'createdAt': createdAt,
//       'updatedAt': updatedAt,
//       'model': model,
//       'customField': customField,
//     };
//   }

//   @override
//   List<Object?> get props =>
//       [id, makeId, name, createdAt, updatedAt, model, customField];
// }

// class ModelResponse extends Model {
//   final String additionalProperty; // Example of an additional property

//   const ModelResponse({
//     required int id,
//     required String modelId,
//     required String makeId,
//     required String name,
//     required String createdAt,
//     required String updatedAt,
//     required this.additionalProperty,
//   }) : super(
//           id: id,
//           modelId: modelId,
//           makeId: makeId,
//           name: name,
//           createdAt: createdAt,
//           updatedAt: updatedAt,
//         );

//   factory ModelResponse.fromJson(Map<String, dynamic> json) {
//     return ModelResponse(
//       id: json['id'] ?? 0, // Default to 0 if 'id' is null
//       modelId: json['model_id'] ??
//           '', // Default to empty string if 'model_id' is null
//       makeId:
//           json['make_id'] ?? '', // Default to empty string if 'make_id' is null
//       name: json['name'] ?? '', // Default to empty string if 'name' is null
//       createdAt: json['created_at'] ??
//           '', // Default to empty string if 'created_at' is null
//       updatedAt: json['updated_at'] ??
//           '', // Default to empty string if 'updated_at' is null
//       additionalProperty: json['additionalProperty'] ??
//           '', // Default to empty string if 'additionalProperty' is null
//     );
//   }

//   @override
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'modelId': modelId,
//       'makeId': makeId,
//       'name': name,
//       'createdAt': createdAt,
//       'updatedAt': updatedAt,
//       'additionalProperty': additionalProperty,
//     };
//   }

//   @override
//   List<Object?> get props => [
//         id,
//         modelId,
//         makeId,
//         name,
//         createdAt,
//         updatedAt,
//         additionalProperty,
//       ];
// }

// lib/features/vendor/vendor_parts_listing/data/model/part_listing/vehicle_make_model.dart

import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/vehicle_make_model_entity.dart';

/// Extended response that carries extra top-level fields alongside the base entity.
class VehicleMakeModel extends VehicleModelEntity {
  final String responseMessage;
  final bool isSuccess;
  final List<DataResponse> vehicleData;

  const VehicleMakeModel({
    required String message,
    required bool status,
    required List<Data> data,
    required this.responseMessage,
    required this.isSuccess,
    required this.vehicleData,
  }) : super(message: message, status: status, data: data);

  factory VehicleMakeModel.fromJson(Map<String, dynamic> json) {
    // Build `data` as List<Data> (by upcasting DataResponse -> Data)
    final List<DataResponse> dataResponses = (json['data'] as List?)
            ?.map((e) => DataResponse.fromJson(
                  (e as Map).cast<String, dynamic>(),
                ))
            .toList() ??
        <DataResponse>[];

    final List<DataResponse> vehicleDataResponses =
        (json['vehicleData'] as List?)
                ?.map((e) => DataResponse.fromJson(
                      (e as Map).cast<String, dynamic>(),
                    ))
                .toList() ??
            <DataResponse>[];

    return VehicleMakeModel(
      // Both keys supported just in case
      message: (json['message'] ?? '').toString(),
      status: (json['status'] ?? false) == true,
      // Upcast to List<Data> for base class
      data: List<Data>.from(dataResponses),
      responseMessage: (json['responseMessage'] ?? '').toString(),
      isSuccess: (json['isSuccess'] ?? false) == true,
      vehicleData: vehicleDataResponses,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'status': status,
      // Always map list items to .toJson()
      'data': data.map((d) => d.toJson()).toList(),
      'responseMessage': responseMessage,
      'isSuccess': isSuccess,
      'vehicleData': vehicleData.map((d) => d.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [
        responseMessage,
        isSuccess,
        vehicleData,
        message,
        status,
        data,
      ];
}

/// Data with an additional field and fixed (de)serialization.
class DataResponse extends Data {
  final String customField;

  const DataResponse({
    required int id,
    required String makeId,
    required String name,
    required String createdAt,
    required String updatedAt,
    required List<ModelResponse> model,
    required this.customField,
  }) : super(
          id: id,
          makeId: makeId,
          name: name,
          createdAt: createdAt,
          updatedAt: updatedAt,
          model: model,
        );

  factory DataResponse.fromJson(Map<String, dynamic> json) {
    final models = (json['model'] as List?)
            ?.map((e) => ModelResponse.fromJson(
                  (e as Map).cast<String, dynamic>(),
                ))
            .toList() ??
        <ModelResponse>[];

    return DataResponse(
      id: _asIntSafe(json['id']),
      // ✅ support both makeId/make_id
      makeId: (json['makeId'] ?? json['make_id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      // ✅ support both createdAt/created_at
      createdAt: (json['createdAt'] ?? json['created_at'] ?? '').toString(),
      updatedAt: (json['updatedAt'] ?? json['updated_at'] ?? '').toString(),
      model: models,
      customField: (json['customField'] ?? '').toString(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'makeId': makeId,
      'name': name,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      // ✅ serialize nested models properly
      'model': model.map((m) => (m as ModelResponse).toJson()).toList(),
      'customField': customField,
    };
  }

  @override
  List<Object?> get props =>
      [id, makeId, name, createdAt, updatedAt, model, customField];
}

/// Model with an additional property and fixed (de)serialization.
class ModelResponse extends Model {
  final String additionalProperty;

  const ModelResponse({
    required int id,
    required String modelId,
    required String makeId,
    required String name,
    required String createdAt,
    required String updatedAt,
    required this.additionalProperty,
  }) : super(
          id: id,
          modelId: modelId,
          makeId: makeId,
          name: name,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory ModelResponse.fromJson(Map<String, dynamic> json) {
    return ModelResponse(
      id: _asIntSafe(json['id']),
      // ✅ support both modelId/model_id
      modelId: (json['modelId'] ?? json['model_id'] ?? '').toString(),
      // ✅ support both makeId/make_id
      makeId: (json['makeId'] ?? json['make_id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      // ✅ support both createdAt/created_at
      createdAt: (json['createdAt'] ?? json['created_at'] ?? '').toString(),
      updatedAt: (json['updatedAt'] ?? json['updated_at'] ?? '').toString(),
      additionalProperty: (json['additionalProperty'] ?? '').toString(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'modelId': modelId,
      'makeId': makeId,
      'name': name,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'additionalProperty': additionalProperty,
    };
  }

  @override
  List<Object?> get props => [
        id,
        modelId,
        makeId,
        name,
        createdAt,
        updatedAt,
        additionalProperty,
      ];
}

/// Local helper because `_asInt` in the entity file is library-private there.
int _asIntSafe(dynamic v) {
  if (v is int) return v;
  if (v is String) return int.tryParse(v) ?? 0;
  return 0;
}
