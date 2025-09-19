// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:fpdart/fpdart.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/entities/reset_passward_entity.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/repositories/reset_passward_repository.dart';
import 'package:picksapart/core/usecase/usecase.dart';

class ResetPasswardUseCase
    implements UseCase<ResetPasswardEntity, ResetPassParams> {
  ResetPasswardRepository resetPasswardRepository;
  ResetPasswardUseCase({
    required this.resetPasswardRepository,
  });
  @override
  Future<Either<Failure, ResetPasswardEntity>> call(params) {
    return resetPasswardRepository.resetPassward(
        otpId: params.otpId,
        accId: params.accId,
        subVendorId: params.subVendorID,
        passward: params.passward);
  }
}

class ResetPassParams {
  String otpId;
  String accId;
  String subVendorID;
  String passward;
  ResetPassParams({
    required this.otpId,
    required this.accId,
    required this.subVendorID,
    required this.passward,
  });
}
