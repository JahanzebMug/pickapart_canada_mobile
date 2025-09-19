// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/verification_code/domain/entities/generate_verification_code_entity.dart';
import 'package:picksapart/features/common/verification_code/domain/repositories/verification_code_repository.dart';

class GenerateVerificationCodeUseCase
    implements
        UseCase<GenerateVerificationCodeEntity,
            GenerateVerificationCodeParams> {
  VerificationCodeRepository verificationCodeRepository;
  GenerateVerificationCodeUseCase({required this.verificationCodeRepository});
  @override
  Future<Either<Failure, GenerateVerificationCodeEntity>> call(params) {
    return verificationCodeRepository.generateOtp(
        accId: params.accId,
        deviceInfo: params.deviceInfo,
        email: params.email,
        subVendorId: params.subVendorId,
        action: params.action);
  }
}

class GenerateVerificationCodeParams {
  String accId;
  String deviceInfo;
  String email;
  String subVendorId;
  String action;
  GenerateVerificationCodeParams(
      {required this.accId,
      required this.deviceInfo,
      required this.email,
      required this.action,
      required this.subVendorId});
}
