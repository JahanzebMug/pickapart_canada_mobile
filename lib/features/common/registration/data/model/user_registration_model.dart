import 'package:picksapart/features/common/registration/domain/entities/registration_entity.dart';

class RegistrationModel extends RegistrationEntity {
  const RegistrationModel(
      {required bool status,
      required String message,
      required int code,
      required String stateCode,
      required String stateName,
      required String accountId,
      required String otpId})
      : super(
            status: status,
            message: message,
            code: code,
            stateCode: stateCode,
            stateName: stateName,
            accountId: accountId,
            otpId: otpId);

  /// Factory method to parse JSON and create a RegistrationModel instance
  factory RegistrationModel.fromJson(Map<String, dynamic> json) {
    return RegistrationModel(
        status: json['status'],
        message: json['message'],
        code: json['code'],
        stateCode: json['data']['state']['state_code'],
        stateName: json['data']['state']['state_name'],
        accountId: json['data']['acc_id'],
        otpId: json['data']['otp_id']);
  }

  /// Converts the RegistrationModel back to JSON
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'code': code,
      'data': {
        'state': {
          'state_code': stateCode,
          'state_name': stateName,
        },
        'acc_id': accountId,
        'otp_id': otpId
      },
    };
  }
}
