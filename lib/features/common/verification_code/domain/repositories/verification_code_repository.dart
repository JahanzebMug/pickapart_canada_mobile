import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/common/verification_code/domain/entities/generate_verification_code_entity.dart';
import 'package:picksapart/features/common/verification_code/domain/entities/verify_otp_entity.dart';

abstract interface class VerificationCodeRepository {
  Future<Either<Failure, GenerateVerificationCodeEntity>> generateOtp(
      {required String accId,
      required String deviceInfo,
      required String email,
      required String subVendorId,
      required String action});

  Future<Either<Failure, VerifyOtpEntity>> verifyOtp(
      {required String otpId,
      required String otp,
      required String operationCode,
      required String deviceInfo});
}
