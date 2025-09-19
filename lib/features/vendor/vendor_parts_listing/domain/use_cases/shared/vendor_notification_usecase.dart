import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/shared/vendor_notifications_entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/repositories/vendor_part_listing_repository.dart';

class WatchVendorNotificationsUseCase
    implements
        UseCaseStream<List<VendorAppNotificationEntity>,
            WatchVendorNotificationsParams> {
  final VendorPartListingRepository repository;
  WatchVendorNotificationsUseCase({required this.repository});

  @override
  Stream<Either<Failure, List<VendorAppNotificationEntity>>> call(
    WatchVendorNotificationsParams p,
  ) {
    return repository.watchVendorNotifications(
      vendorId: p.vendorId,
      limit: p.limit,
    );
  }
}

class WatchVendorNotificationsParams {
  final String vendorId;
  final int limit;
  const WatchVendorNotificationsParams({
    required this.vendorId,
    this.limit = 50,
  });
}
