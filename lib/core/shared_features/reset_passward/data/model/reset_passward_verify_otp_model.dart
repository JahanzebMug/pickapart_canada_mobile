import 'package:picksapart/core/shared_features/reset_passward/domain/entities/reset_passward_verify_otp_entity.dart';

class ResetPasswardVerifyOtpModel extends ResetPassVerifyOtpEntity {
  ResetPasswardVerifyOtpModel({required super.status, required super.message});

  factory ResetPasswardVerifyOtpModel.fromJson(Map<String, dynamic> json) {
    return ResetPasswardVerifyOtpModel(
      status: json['status'] ?? false,
      message: json['message'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
    };
  }
}
