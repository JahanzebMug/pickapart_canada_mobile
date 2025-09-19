import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/add_part_entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/add_part_images.entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/all_parts_enitity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/inventory_category_entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/part_update_entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/vehicle_make_model_entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/vehicle_parts_entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/part_list_channel_access_entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/shared/vendor_all_parts_entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/shared/vendor_notifications_entity.dart';

abstract interface class VendorPartListingRepository {
  Future<Either<Failure, VehicleModelEntity>> getVehicleMakeModel();

  Future<Either<Failure, InventoryCategoryEntity>> getInventoryCategory(
      {required String vendorID});

  Future<Either<Failure, VehiclePartsEntity>> getPartCategorise();

  Future<Either<Failure, AddPartEntity>> addParts({
    required String vendId,
    required String subVenId,
    required String inveId,
    required String makeId,
    required String modelId,
    required String catId,
    required String subCatId,
    required String year,
    required String description,
    required String salePrice,
    required String retailPrice,
    required String quantity,
    required String stockId,
  });

  Future<Either<Failure, AddPartImagesEntity>> addPartsImages({
    required Map<String, String> protocolJson,
    required Uint8List partsImages,
  });

  // =================   FOR PARTS LISTING CHANNEL SUBSCRIBE=================
  Future<Either<Failure, GetPartListChannelAccessEntity>>
      getPartListingChannelAccess({
    required String vendorId,
    required String operation,
    required String channelName,
  });

  ///   GET DTA OF ALL PARTS FROM API
  Future<Either<Failure, AllPartsEntity>> getAllParts();

  /// ✅ UPDATE EXISTING PART
  Future<Either<Failure, PartUpdateEntity>> updatePart({
    required String partId,
    required String vendId,
    required String subVenId,
    required String inveId,
    required String makeId,
    required String modelId,
    required String catId,
    required String subCatId,
    required String year,
    required String description,
    required String salePrice,
    required String retailPrice,
    required String quantity,
  });

/////. BELOW THIS NEW METHOD FOR FETCHING PARTS FOR VENDOR

  Future<Either<Failure, VnedorAllPartsEntity>> fetchVendorAllListedParts({
    required String vendorId,
    required bool isOverview,
    required int perPage,
    required int page,
    required String pageUrl,
  });

  // ============ FETCH VENDOR ALL NOTITFICATION
  Stream<Either<Failure, List<VendorAppNotificationEntity>>>
      watchVendorNotifications({
    required String vendorId,
    int limit = 50,
  });
}
