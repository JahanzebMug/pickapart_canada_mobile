// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/vendor_profile_entity.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/repositories/vendor_account_repository.dart';

class VendorProfilesUseCase
    implements UseCase<VendorProfileResponseEntity, VendorProfilesParams> {
  VendorAccountRepository vendorAccountRepository;

  VendorProfilesUseCase({required this.vendorAccountRepository});

  @override
  Future<Either<Failure, VendorProfileResponseEntity>> call(params) {
    return vendorAccountRepository.vendorProfiles(
        accountId: params.accountId, vendorId: params.vendorId);
  }
}

class VendorProfilesParams {
  String accountId;
  String? vendorId;
  VendorProfilesParams({required this.accountId, this.vendorId});
}
