import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/vehicle_make_model_entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/repositories/vendor_part_listing_repository.dart';

class CarMakeModelUseCase implements UseCase<VehicleModelEntity, NoParamsMM> {
  final VendorPartListingRepository repository;

  CarMakeModelUseCase({
    required this.repository,
  });

  @override
  Future<Either<Failure, VehicleModelEntity>> call(NoParamsMM params) {
    return repository.getVehicleMakeModel();
  }
}

// no_params.dart

class NoParamsMM {
  const NoParamsMM();
}
