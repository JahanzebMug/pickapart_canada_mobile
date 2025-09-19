import 'package:picksapart/features/common/verification_code/domain/entities/generate_verification_code_entity.dart';

class GenerateVerificationCodeModel extends GenerateVerificationCodeEntity {
  /// Constructor
  GenerateVerificationCodeModel({
    required bool status,
    required String message,
    required String otpId,
  }) : super(
          status: status,
          message: message,
          otpId: otpId,
        );

  /// Factory method to create an instance from a JSON map
  factory GenerateVerificationCodeModel.fromJson(Map<String, dynamic> json) {
    return GenerateVerificationCodeModel(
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
