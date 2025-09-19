import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/shared/vendor_all_parts_entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/repositories/vendor_part_listing_repository.dart';

class VendorAllListedPartsUseCase
    implements UseCase<VnedorAllPartsEntity, VendorAllListedPartsParams> {
  final VendorPartListingRepository repository;
  VendorAllListedPartsUseCase({required this.repository});

  @override
  Future<Either<Failure, VnedorAllPartsEntity>> call(
      VendorAllListedPartsParams p) {
    return repository.fetchVendorAllListedParts(
        vendorId: p.vnedorId,
        isOverview: p.isoverView,
        perPage: p.perPage,
        page: p.page,
        pageUrl: p.pageUrl);
  }
}

class VendorAllListedPartsParams {
  final String vnedorId;
  final bool isoverView;

  final int perPage;
  final int page;
  final String pageUrl;

  VendorAllListedPartsParams(
      {required this.vnedorId,
      required this.isoverView,
      required this.page,
      required this.perPage,
      required this.pageUrl});
}
