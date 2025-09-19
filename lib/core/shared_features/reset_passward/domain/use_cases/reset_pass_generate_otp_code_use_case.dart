// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/entities/generate_otp_entity.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/repositories/reset_passward_repository.dart';
import 'package:picksapart/core/usecase/usecase.dart';

class ResetPasswardGenerateOtpUseCase
    implements
        UseCase<ResetPasswardGenerateOtpEntity,
            ResetPasswardGenerateOtpParams> {
  ResetPasswardRepository resetPasswardRepository;
  ResetPasswardGenerateOtpUseCase({required this.resetPasswardRepository});
  @override
  Future<Either<Failure, ResetPasswardGenerateOtpEntity>> call(params) {
    return resetPasswardRepository.generateOtp(
        accId: params.accId,
        deviceInfo: params.deviceInfo,
        email: params.email,
        subVendorId: params.subVendorId,
        action: params.action);
  }
}

class ResetPasswardGenerateOtpParams {
  String accId;
  String deviceInfo;
  String email;
  String subVendorId;
  String action;
  ResetPasswardGenerateOtpParams(
      {required this.accId,
      required this.deviceInfo,
      required this.email,
      required this.action,
      required this.subVendorId});
}
