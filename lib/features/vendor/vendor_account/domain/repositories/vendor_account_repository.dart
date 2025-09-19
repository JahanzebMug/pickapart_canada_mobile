import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/get_profile_by_id_entity.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/vendor_profile_entity.dart';

abstract interface class VendorAccountRepository {
  Future<Either<Failure, VendorProfileResponseEntity>> vendorProfiles({
    required String accountId,
    String? vendorId,
  });

  Future<Either<Failure, GetProfileByIdEntity>> getProfileById({
    required String accountId,
  });
}
