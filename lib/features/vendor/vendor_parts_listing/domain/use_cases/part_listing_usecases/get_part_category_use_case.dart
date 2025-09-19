import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/vehicle_parts_entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/repositories/vendor_part_listing_repository.dart';

class GetPartCategoryUseCase implements UseCase<VehiclePartsEntity, NoParams> {
  final VendorPartListingRepository repository;

  GetPartCategoryUseCase({
    required this.repository,
  });

  @override
  Future<Either<Failure, VehiclePartsEntity>> call(NoParams params) {
    return repository.getPartCategorise();
  }
}

class NoParams {
  const NoParams();
}
