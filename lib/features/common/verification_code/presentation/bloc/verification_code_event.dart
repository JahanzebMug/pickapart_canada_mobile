// ignore_for_file: public_member_api_docs, sort_constructors_first, must_be_immutable
part of 'verification_code_bloc.dart';

sealed class VerificationCodeEvent extends Equatable {
  const VerificationCodeEvent();

  @override
  List<Object> get props => [];
}

final class GenerateVerificationCodeEvent extends VerificationCodeEvent {
  String accId;

  String email;
  String subVendorId;
  String action;

  GenerateVerificationCodeEvent(
      {required this.accId,
      required this.action,
      required this.email,
      required this.subVendorId});

  @override
  List<Object> get props => [
        accId,
      ];
}

final class VerifyOtpEvent extends VerificationCodeEvent {
  String otpId;
  String otp;

  String operationCode;
  VerifyOtpEvent({
    required this.otpId,
    required this.otp,
    required this.operationCode,
  });

  @override
  List<Object> get props => [otp, otpId, operationCode];
}
