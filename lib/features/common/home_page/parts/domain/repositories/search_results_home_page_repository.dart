import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/inventory_category_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/search_result_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/send_part_request_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/set_part_impression_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/vehicle_make_model_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/vehicle_parts_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/vin_scaned_entiy.dart';

abstract interface class SearchResultsHomePageRepository {
  Future<Either<Failure, VehicleModelEntity>> getVehicleMakeModel();

  Future<Either<Failure, InventoryCategoryEntity>> getInventoryCategory();

  Future<Either<Failure, VehiclePartsEntity>> getPartCategorise();

  Future<Either<Failure, SearchResultEntity>> getSearchResults({
    required int pageNo,
    required int pageLength,
    required String makeId,
    required String modelId,
    required String partId,
    required String subPartId,
    required String year,
    required String stateName,
    required String sortBy,
    required String location,
    required String country,
    required String long,
    required String lat,
    required String disValue,
    required String inventoryClass,
  });

  Future<Either<Failure, SetPartImpressionEntity>> setPartImpression({
    required String doerId,
    required String partId,
    required String vendId,
    required String accId,
    required String type,
    required int value,
  });

  Future<Either<Failure, VinScanEntity>> getVinScannedResult({
    required String vinNumber,
  });

  Future<Either<Failure, SendPartRequestEntity>> sendPartRequest({
    required String partId,
    required String vendorId,
    required String sendorAccId,
    required String message,
  });
}
