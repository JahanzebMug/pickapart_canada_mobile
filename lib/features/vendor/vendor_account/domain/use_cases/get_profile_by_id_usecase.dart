// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/get_profile_by_id_entity.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/repositories/vendor_account_repository.dart';

class GetProfileByIdUseCase
    implements UseCase<GetProfileByIdEntity, GetProfileByIdParams> {
  VendorAccountRepository vendorAccountRepository;

  GetProfileByIdUseCase({required this.vendorAccountRepository});

  @override
  Future<Either<Failure, GetProfileByIdEntity>> call(params) {
    return vendorAccountRepository.getProfileById(accountId: params.accountId);
  }
}

class GetProfileByIdParams {
  String accountId;

  GetProfileByIdParams({
    required this.accountId,
  });
}
