// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:fpdart/fpdart.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/part_list_channel_access_entity.dart';

import '../../repositories/vendor_part_listing_repository.dart';

class GetPartListingChannelAccessUseCase
    implements
        UseCase<GetPartListChannelAccessEntity, PartListingOverviewParams> {
  final VendorPartListingRepository repository;

  GetPartListingChannelAccessUseCase({
    required this.repository,
  });

  @override
  Future<Either<Failure, GetPartListChannelAccessEntity>> call(
      PartListingOverviewParams params) {
    return repository.getPartListingChannelAccess(
        vendorId: params.vendorId,
        operation: params.operation,
        channelName: params.channelName);
  }
}

class PartListingOverviewParams {
  String vendorId;
  String operation;
  String channelName;
  PartListingOverviewParams({
    required this.vendorId,
    required this.operation,
    required this.channelName,
  });
}
