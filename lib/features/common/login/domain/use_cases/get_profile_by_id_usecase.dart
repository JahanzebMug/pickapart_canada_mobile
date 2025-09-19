// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/login/domain/repositories/login_repository.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/get_profile_by_id_entity.dart';

class GetProfileByIdInLogUseCase
    implements UseCase<GetProfileByIdEntity, GetProfileByIdParams> {
  LoginRepository loginRepository;

  GetProfileByIdInLogUseCase({required this.loginRepository});

  @override
  Future<Either<Failure, GetProfileByIdEntity>> call(params) {
    return loginRepository.getProfileById(accountId: params.accountId);
  }
}

class GetProfileByIdParams {
  String accountId;

  GetProfileByIdParams({
    required this.accountId,
  });
}
