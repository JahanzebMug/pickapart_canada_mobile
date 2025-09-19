class RegistrationEntity {
  final bool status;
  final String message;
  final int code;
  final String stateCode;
  final String stateName;
  final String accountId;
  final String otpId;

  const RegistrationEntity({
    required this.status,
    required this.message,
    required this.code,
    required this.stateCode,
    required this.stateName,
    required this.accountId,
    required this.otpId,
  });
}
