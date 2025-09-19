// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:fpdart/fpdart.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/login/domain/entities/update_fcm.dart';
import 'package:picksapart/features/common/login/domain/repositories/login_repository.dart';

class UpdateFcmUseCase implements UseCase<UpdateFcmEntity, UpdateFcmParams> {
  LoginRepository loginRepository;
  UpdateFcmUseCase({
    required this.loginRepository,
  });
  @override
  Future<Either<Failure, UpdateFcmEntity>> call(params) {
    return loginRepository.updateFcm(
        accountId: params.accID, fcmToken: params.fcm);
  }
}

class UpdateFcmParams {
  String accID;
  String fcm;
  // String accId;
  UpdateFcmParams({
    required this.accID,
    required this.fcm,
  });
}
