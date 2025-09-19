// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:fpdart/fpdart.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/all_parts_enitity.dart';

import '../../repositories/vendor_part_listing_repository.dart';

class AllPartsUseCase implements UseCase<AllPartsEntity, NoParamsParts> {
  final VendorPartListingRepository repository;

  AllPartsUseCase({
    required this.repository,
  });

  @override
  Future<Either<Failure, AllPartsEntity>> call(NoParamsParts params) {
    return repository.getAllParts();
  }
}

class NoParamsParts {}
