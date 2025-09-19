import 'package:picksapart/features/common/login/domain/entities/update_fcm.dart';

class UpdateFcmModel extends UpdateFcmEntity {
  const UpdateFcmModel({
    required super.status,
    required super.message,
  });

  factory UpdateFcmModel.fromJson(Map<String, dynamic> json) {
    return UpdateFcmModel(
      status: (json['status'] as bool?) ?? false,
      message: (json['message'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
      };

  UpdateFcmModel copyWith({
    bool? status,
    String? message,
  }) {
    return UpdateFcmModel(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }
}
