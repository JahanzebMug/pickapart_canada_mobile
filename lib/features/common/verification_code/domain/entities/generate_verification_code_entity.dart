class GenerateVerificationCodeEntity {
  final bool status;
  final String message;
  final String otpId;

  /// Constructor
  GenerateVerificationCodeEntity({
    required this.status,
    required this.message,
    required this.otpId,
  });
}
