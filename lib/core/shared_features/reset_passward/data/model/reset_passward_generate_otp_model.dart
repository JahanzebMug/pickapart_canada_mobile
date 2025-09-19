import 'package:picksapart/core/shared_features/reset_passward/domain/entities/generate_otp_entity.dart';

class ResetPassGenerateOtpModel extends ResetPasswardGenerateOtpEntity {
  /// Constructor
  ResetPassGenerateOtpModel({
    required bool status,
    required String message,
    required String otpId,
  }) : super(
          status: status,
          message: message,
          otpId: otpId,
        );

  /// Factory method to create an instance from a JSON map
  factory ResetPassGenerateOtpModel.fromJson(Map<String, dynamic> json) {
    return ResetPassGenerateOtpModel(
      status: json['status'] as bool,
      message: json['message'] as String,
      otpId: json['data']['otp_id'] as String,
    );
  }

  /// Converts the model to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': {
        'otp_id': otpId,
      },
    };
  }
}
