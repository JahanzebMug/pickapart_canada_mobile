// ignore_for_file: must_be_immutable

part of 'reset_pass_bloc.dart';

sealed class ResetPassEvent extends Equatable {
  const ResetPassEvent();

  @override
  List<Object> get props => [];
}

final class GenerateOtpCodeEvent extends ResetPassEvent {
  String accId;

  String email;
  String subVendorId;
  String action;
  GenerateOtpCodeEvent(
      {required this.accId,
      required this.action,
      required this.email,
      required this.subVendorId});
}

final class VerifyOtpCodeEvent extends ResetPassEvent {
  String otpId;
  String otp;

  String operationCode;
  VerifyOtpCodeEvent({
    required this.otpId,
    required this.otp,
    required this.operationCode,
  });
}

final class ResetPasswardEvent extends ResetPassEvent {
  String otpId;
  String accId;
  String subVendorID;
  String passward;
  ResetPasswardEvent({
    required this.otpId,
    required this.accId,
    required this.subVendorID,
    required this.passward,
  });
}
