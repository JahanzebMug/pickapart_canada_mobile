// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:fpdart/fpdart.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/entities/reset_passward_verify_otp_entity.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/repositories/reset_passward_repository.dart';
import 'package:picksapart/core/usecase/usecase.dart';

class ResetPassVerifyOtpUseCase
    implements UseCase<ResetPassVerifyOtpEntity, ResetPassVerifyOtpParams> {
  ResetPasswardRepository resetPasswardRepository;
  ResetPassVerifyOtpUseCase({
    required this.resetPasswardRepository,
  });
  @override
  Future<Either<Failure, ResetPassVerifyOtpEntity>> call(params) {
    return resetPasswardRepository.verifyOtp(
        otpId: params.otpId,
        otp: params.otp,
        operationCode: params.operationCode,
        deviceInfo: params.deviceInfo);
  }
}

class ResetPassVerifyOtpParams {
  String otpId;
  String otp;
  String deviceInfo;
  String operationCode;
  ResetPassVerifyOtpParams({
    required this.otpId,
    required this.otp,
    required this.deviceInfo,
    required this.operationCode,
  });
}
