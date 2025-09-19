import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/add_part_images.entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/repositories/vendor_part_listing_repository.dart';

class AddPartImagesUseCase
    implements UseCase<AddPartImagesEntity, AddPartImagesParams> {
  final VendorPartListingRepository repository;

  AddPartImagesUseCase({
    required this.repository,
  });

  @override
  Future<Either<Failure, AddPartImagesEntity>> call(
      AddPartImagesParams params) {
    return repository.addPartsImages(
        protocolJson: params.protocolJson, partsImages: params.partImages);
  }
}

// no_params.dart

class AddPartImagesParams {
  Map<String, String> protocolJson;
  Uint8List partImages;
  AddPartImagesParams({required this.partImages, required this.protocolJson});
}
