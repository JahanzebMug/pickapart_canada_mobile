// ignore_for_file: must_be_immutable

part of 'reset_pass_bloc.dart';

sealed class ResetPassState extends Equatable {
  const ResetPassState();

  @override
  List<Object> get props => [];
}

final class ResetPassInitial extends ResetPassState {}

final class GenerateOtpLoadingState extends ResetPassState {}

final class GenerateSuccessState extends ResetPassState {
  ResetPasswardGenerateOtpEntity resetPasswardGenerateOtpEntity;
  GenerateSuccessState({required this.resetPasswardGenerateOtpEntity});
}

final class GenerateOtpErrorState extends ResetPassState {
  String error;
  GenerateOtpErrorState({required this.error});
}

// ==========================================
final class VerifyotpLoadingState extends ResetPassState {}

final class VerifyotpSuccessState extends ResetPassState {
  ResetPassVerifyOtpEntity resetPassVerifyOtpEntity;
  VerifyotpSuccessState({required this.resetPassVerifyOtpEntity});
}

final class VerifyotpErrorState extends ResetPassState {
  String error;
  VerifyotpErrorState({required this.error});
}

// ==========================================
final class ResetPasswardLoadingState extends ResetPassState {}

final class ResetPasswardSuccessState extends ResetPassState {
  ResetPasswardEntity resetPasswardEntity;
  ResetPasswardSuccessState({required this.resetPasswardEntity});
}

final class ResetPasswardErrorState extends ResetPassState {
  String error;
  ResetPasswardErrorState({required this.error});
}
