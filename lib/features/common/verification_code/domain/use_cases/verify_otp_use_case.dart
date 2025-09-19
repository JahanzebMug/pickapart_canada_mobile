// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:fpdart/fpdart.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/verification_code/domain/entities/verify_otp_entity.dart';
import 'package:picksapart/features/common/verification_code/domain/repositories/verification_code_repository.dart';

class VerifyOtpUseCase implements UseCase<VerifyOtpEntity, VerifyOtpParams> {
  VerificationCodeRepository verificationCodeRepository;
  VerifyOtpUseCase({
    required this.verificationCodeRepository,
  });
  @override
  Future<Either<Failure, VerifyOtpEntity>> call(params) {
    return verificationCodeRepository.verifyOtp(
        otpId: params.otpId,
        otp: params.otp,
        operationCode: params.operationCode,
        deviceInfo: params.deviceInfo);
  }
}

class VerifyOtpParams {
  String otpId;
  String otp;
  String deviceInfo;
  String operationCode;
  VerifyOtpParams({
    required this.otpId,
    required this.otp,
    required this.deviceInfo,
    required this.operationCode,
  });
}
