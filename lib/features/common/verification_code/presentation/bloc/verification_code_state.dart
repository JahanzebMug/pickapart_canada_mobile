// ignore_for_file: public_member_api_docs, sort_constructors_first, must_be_immutable
part of 'verification_code_bloc.dart';

sealed class VerificationCodeState extends Equatable {
  const VerificationCodeState();

  @override
  List<Object> get props => [];
}

final class VerificationCodeInitial extends VerificationCodeState {}

class GenerateVerificationCodeSuccessState extends VerificationCodeState {
  GenerateVerificationCodeEntity generateVerificationCodeEntity;
  GenerateVerificationCodeSuccessState({
    required this.generateVerificationCodeEntity,
  });
}

class GenerateVerificationCodeFailureState extends VerificationCodeState {
  String message;
  GenerateVerificationCodeFailureState({
    required this.message,
  });
}

class VerifyOtpLoadingState extends VerificationCodeState {}

class VerifyOtpSuccessState extends VerificationCodeState {
  VerifyOtpEntity verifyOtpEntity;
  VerifyOtpSuccessState({
    required this.verifyOtpEntity,
  });
}

class VerifyOtpFailureState extends VerificationCodeState {
  String error;
  VerifyOtpFailureState({
    required this.error,
  });
}
