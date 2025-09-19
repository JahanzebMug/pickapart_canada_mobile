import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/inventory_category_entity.dart';

import '../../repositories/vendor_part_listing_repository.dart';

class GetInventoryUseCase
    implements UseCase<InventoryCategoryEntity, GetInventoryCategoryParams> {
  final VendorPartListingRepository repository;

  GetInventoryUseCase({
    required this.repository,
  });

  @override
  Future<Either<Failure, InventoryCategoryEntity>> call(
      GetInventoryCategoryParams params) {
    return repository.getInventoryCategory(vendorID: params.vendorID);
  }
}

class GetInventoryCategoryParams {
  String vendorID;
  GetInventoryCategoryParams({required this.vendorID});
}
