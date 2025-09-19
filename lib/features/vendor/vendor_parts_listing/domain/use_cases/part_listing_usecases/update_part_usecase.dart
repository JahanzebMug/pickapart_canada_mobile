// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:fpdart/fpdart.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/part_update_entity.dart';

import '../../repositories/vendor_part_listing_repository.dart';

class UpdatePartUseCase implements UseCase<PartUpdateEntity, UpdatePartParams> {
  final VendorPartListingRepository repository;

  UpdatePartUseCase({required this.repository});

  @override
  Future<Either<Failure, PartUpdateEntity>> call(UpdatePartParams params) {
    return repository.updatePart(
      partId: params.partId,
      vendId: params.vendId,
      subVenId: params.subVenId,
      inveId: params.inveId,
      makeId: params.makeId,
      modelId: params.modelId,
      catId: params.catId,
      subCatId: params.subCatId,
      year: params.year,
      description: params.description,
      salePrice: params.salePrice,
      retailPrice: params.retailPrice,
      quantity: params.quantity
    );
  }
}

class UpdatePartParams {
  final String partId;
  final String vendId;
  final String subVenId;
  final String inveId;
  final String makeId;
  final String modelId;
  final String catId;
  final String subCatId;
  final String year;

  final String description;
  final String salePrice;
  final String retailPrice;
  final String quantity;

  UpdatePartParams(
      {required this.partId,
      required this.vendId,
      required this.subVenId,
      required this.inveId,
      required this.makeId,
      required this.modelId,
      required this.catId,
      required this.subCatId,
      required this.year,
      required this.description,
      required this.salePrice,
      required this.retailPrice,
      required this.quantity});
}
