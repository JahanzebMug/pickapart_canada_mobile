import 'package:picksapart/core/shared_features/reset_passward/domain/entities/reset_passward_entity.dart';

class ResetPasswardModel extends ResetPasswardEntity {
  ResetPasswardModel({
    required bool status,
    required String message,
    required int code,
  }) : super(status: status, message: message, code: code);

  /// Creates a new [ResetPasswardModel] instance from a JSON map.
  factory ResetPasswardModel.fromJson(Map<String, dynamic> json) {
    return ResetPasswardModel(
      status: json['status'] as bool,
      message: json['message'] as String,
      code: json['code'] as int,
    );
  }

  /// Converts this [ResetPasswardModel] instance into a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'code': code,
    };
  }
}
