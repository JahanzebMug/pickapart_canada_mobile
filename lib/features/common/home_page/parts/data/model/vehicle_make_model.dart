// vehicle_make_model.dart
//
// DATA model that extends the ENTITY.
// - Parses server JSON using snake_case keys.
// - Emits DataResponse/ModelResponse which extend Data/Model.
// - toJson() uses snake_case so it round-trips with the API.
// - Safe to use for parsing BOTH API and cached raw JSON.

import 'package:picksapart/features/common/home_page/parts/domain/entities/vehicle_make_model_entity.dart';

class VehicleModelResponse extends VehicleModelEntity {
  final String responseMessage;
  final bool isSuccess;
  final List<DataResponse> vehicleData;

  const VehicleModelResponse({
    required String message,
    required bool status,
    required List<Data> data,
    required this.responseMessage,
    required this.isSuccess,
    required this.vehicleData,
  }) : super(message: message, status: status, data: data);

  /// Server/cached raw JSON -> VehicleModelResponse (snake_case aware)
  factory VehicleModelResponse.fromJson(Map<String, dynamic> json) {
    final List<DataResponse> parsedData = (json['data'] as List?)
            ?.map((item) =>
                DataResponse.fromJson((item as Map).cast<String, dynamic>()))
            .toList() ??
        <DataResponse>[];

    final List<DataResponse> parsedVehicleData = (json['vehicleData'] as List?)
            ?.map((item) =>
                DataResponse.fromJson((item as Map).cast<String, dynamic>()))
            .toList() ??
        <DataResponse>[];

    return VehicleModelResponse(
      message: (json['message'] ?? '').toString(),
      status: (json['status'] ?? false) == true,
      data: parsedData, // as Data because DataResponse extends Data
      responseMessage: (json['responseMessage'] ?? '').toString(),
      isSuccess: (json['isSuccess'] ?? false) == true,
      vehicleData: parsedVehicleData,
    );
  }

  /// Serialize with snake_case keys to match API (and cache raw safely if needed).
  @override
  Map<String, dynamic> toJson() => {
        'message': message,
        'status': status,
        // Prefer to serialize vehicleData (DataResponse list).
        // If empty, fall back to `data` cast to DataResponse-like maps.
        'data': vehicleData.isNotEmpty
            ? vehicleData.map((e) => e.toJson()).toList()
            : data.map((e) {
                if (e is DataResponse) return e.toJson();
                // Fallback mapping from pure entity to snake_case
                return {
                  'id': e.id,
                  'make_id': e.makeId,
                  'name': e.name,
                  'created_at': e.createdAt,
                  'updated_at': e.updatedAt,
                  'model': e.model.map((m) {
                    if (m is ModelResponse) return m.toJson();
                    return {
                      'id': m.id,
                      'model_id': m.modelId,
                      'make_id': m.makeId,
                      'name': m.name,
                      'created_at': m.createdAt,
                      'updated_at': m.updatedAt,
                    };
                  }).toList(),
                };
              }).toList(),
        'responseMessage': responseMessage,
        'isSuccess': isSuccess,
        'vehicleData': vehicleData.map((e) => e.toJson()).toList(),
      };

  @override
  List<Object?> get props =>
      [responseMessage, isSuccess, vehicleData, message, status, data];
}

class DataResponse extends Data {
  final String customField; // optional extra field

  const DataResponse({
    required int id,
    required String makeId,
    required String name,
    required String createdAt,
    required String updatedAt,
    required List<ModelResponse> model,
    this.customField = '',
  }) : super(
          id: id,
          makeId: makeId,
          name: name,
          createdAt: createdAt,
          updatedAt: updatedAt,
          model: model,
        );

  /// Server JSON is snake_case
  factory DataResponse.fromJson(Map<String, dynamic> json) {
    final models = (json['model'] as List?)
            ?.map((e) =>
                ModelResponse.fromJson((e as Map).cast<String, dynamic>()))
            .toList() ??
        <ModelResponse>[];

    return DataResponse(
      id: _asInt(json['id']),
      makeId: (json['make_id'] ?? json['makeId'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      createdAt: (json['created_at'] ?? json['createdAt'] ?? '').toString(),
      updatedAt: (json['updated_at'] ?? json['updatedAt'] ?? '').toString(),
      model: models,
      customField: (json['customField'] ?? '').toString(),
    );
  }

  /// toJson with snake_case so you can round-trip with the API easily.
  @override
  Map<String, dynamic> toJson() => {
        'id': id,
        'make_id': makeId,
        'name': name,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'model': model.map((m) {
          if (m is ModelResponse) return m.toJson();
          return {
            'id': m.id,
            'model_id': m.modelId,
            'make_id': m.makeId,
            'name': m.name,
            'created_at': m.createdAt,
            'updated_at': m.updatedAt,
          };
        }).toList(),
        'customField': customField,
      };

  @override
  List<Object?> get props =>
      [id, makeId, name, createdAt, updatedAt, model, customField];
}

class ModelResponse extends Model {
  final String additionalProperty; // optional extra field

  const ModelResponse({
    required int id,
    required String modelId,
    required String makeId,
    required String name,
    required String createdAt,
    required String updatedAt,
    this.additionalProperty = '',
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
      id: _asInt(json['id']),
      modelId: (json['model_id'] ?? json['modelId'] ?? '').toString(),
      makeId: (json['make_id'] ?? json['makeId'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      createdAt: (json['created_at'] ?? json['createdAt'] ?? '').toString(),
      updatedAt: (json['updated_at'] ?? json['updatedAt'] ?? '').toString(),
      additionalProperty: (json['additionalProperty'] ?? '').toString(),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        'id': id,
        'model_id': modelId,
        'make_id': makeId,
        'name': name,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'additionalProperty': additionalProperty,
      };

  @override
  List<Object?> get props =>
      [id, modelId, makeId, name, createdAt, updatedAt, additionalProperty];
}

/// Same helper as in entity file (duplicate here to keep files independent)
int _asInt(dynamic v) {
  if (v is int) return v;
  if (v is String) return int.tryParse(v) ?? 0;
  return 0;
}
