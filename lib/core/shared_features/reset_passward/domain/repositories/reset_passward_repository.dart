import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/entities/generate_otp_entity.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/entities/reset_passward_entity.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/entities/reset_passward_verify_otp_entity.dart';

abstract interface class ResetPasswardRepository {
  Future<Either<Failure, ResetPasswardGenerateOtpEntity>> generateOtp(
      {required String accId,
      required String deviceInfo,
      required String email,
      required String subVendorId,
      required String action});

  Future<Either<Failure, ResetPassVerifyOtpEntity>> verifyOtp(
      {required String otpId,
      required String otp,
      required String operationCode,
      required String deviceInfo});

  Future<Either<Failure, ResetPasswardEntity>> resetPassward({
    required String otpId,
    required String accId,
    required String subVendorId,
    required String passward,
  });
}
