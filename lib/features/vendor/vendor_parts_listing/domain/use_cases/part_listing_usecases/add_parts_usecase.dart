// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:fpdart/fpdart.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/add_part_entity.dart';

import '../../repositories/vendor_part_listing_repository.dart';

class AddPartUseCaseCase implements UseCase<AddPartEntity, AddPartParams> {
  final VendorPartListingRepository repository;

  AddPartUseCaseCase({
    required this.repository,
  });

  @override
  Future<Either<Failure, AddPartEntity>> call(AddPartParams params) {
    return repository.addParts(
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
        quantity: params.quantit,
        stockId: params.stockId);
  }
}

class AddPartParams {
  String vendId;
  String subVenId;
  String inveId;
  String makeId;
  String modelId;
  String catId;
  String subCatId;
  String year;
  String description;
  String salePrice;
  String retailPrice;

  String quantit;
  String stockId;
  AddPartParams(
      {required this.vendId,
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
      required this.quantit,
      required this.stockId});
}
