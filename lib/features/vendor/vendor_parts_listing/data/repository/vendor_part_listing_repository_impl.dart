import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/datasource/remote_data_source/vendor_part_listing_remote_data_source.dart';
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
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/repositories/vendor_part_listing_repository.dart';

class VendorPartListingRepositoryIml implements VendorPartListingRepository {
  final VendorPartListindDataSource vendorPartListindDataSource;

  VendorPartListingRepositoryIml({required this.vendorPartListindDataSource});
  @override
  Future<Either<Failure, VehicleModelEntity>> getVehicleMakeModel() async {
    try {
      final result = await vendorPartListindDataSource.getVehicleMakeModel();

      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  @override
  Future<Either<Failure, InventoryCategoryEntity>> getInventoryCategory(
      {required String vendorID}) async {
    try {
      final result = await vendorPartListindDataSource.getInventoryCategory(
          vendorID: vendorID);

      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  @override
  Future<Either<Failure, VehiclePartsEntity>> getPartCategorise() async {
    try {
      final result = await vendorPartListindDataSource.getPartCategorise();
      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  @override
  Future<Either<Failure, AddPartEntity>> addParts(
      {required String vendId,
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
      required String stockId}) async {
    try {
      final result = await vendorPartListindDataSource.addParts(
          vendId: vendId,
          subVenId: subVenId,
          inveId: inveId,
          makeId: makeId,
          modelId: modelId,
          catId: catId,
          subCatId: subCatId,
          year: year,
          description: description,
          salePrice: salePrice,
          retailPrice: retailPrice,
          stockId: stockId,
          quantity: quantity);

      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  @override
  Future<Either<Failure, AddPartImagesEntity>> addPartsImages(
      {required Map<String, String> protocolJson,
      required Uint8List partsImages}) async {
    try {
      final result = await vendorPartListindDataSource.addPartsImages(
          protocolJson: protocolJson, partsImages: partsImages);
      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  ///  ----------------------------  GET PARTLISTING CHANNEL ACCESS
  @override
  Future<Either<Failure, GetPartListChannelAccessEntity>>
      getPartListingChannelAccess(
          {required String vendorId,
          required String operation,
          required String channelName}) async {
    try {
      final result =
          await vendorPartListindDataSource.getPartListingChannelAccess(
              vendorId: vendorId,
              operation: operation,
              channelName: channelName);
      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  /// =========== GET ALL PARTS
  @override
  Future<Either<Failure, AllPartsEntity>> getAllParts() async {
    try {
      final result = await vendorPartListindDataSource.getAllParts();
      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  // =============== UPDATE PART

  @override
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
  }) async {
    try {
      final result = await vendorPartListindDataSource.updatePart(
          partId: partId,
          vendId: vendId,
          subVenId: subVenId,
          inveId: inveId,
          makeId: makeId,
          modelId: modelId,
          catId: catId,
          subCatId: subCatId,
          year: year,
          description: description,
          salePrice: salePrice,
          retailPrice: retailPrice,
          quantity: quantity);

      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  @override
  Future<Either<Failure, VnedorAllPartsEntity>> fetchVendorAllListedParts({
    required String vendorId,
    required bool isOverview,
    required int perPage,
    required int page,
    required String pageUrl,
  }) async {
    try {
      final model = await vendorPartListindDataSource.fetchAllVendorListedParts(
        vendorId: vendorId,
        isOverview: isOverview,
        perPage: perPage,
        page: page,
      );

      // Model already extends VnedorAllPartsEntity, so we can return it directly.
      final VnedorAllPartsEntity entity = model;
      return Right(entity);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  /// Live Firestore notifications for a specific vendor
  @override
  Stream<Either<Failure, List<VendorAppNotificationEntity>>>
      watchVendorNotifications({
    required String vendorId,
    int limit = 50,
  }) {
    try {
      return vendorPartListindDataSource
          .watchVendorNotifications(vendorId: vendorId, limit: limit)
          .map<Either<Failure, List<VendorAppNotificationEntity>>>(
            (list) => Right(list),
          )
          .transform(StreamTransformer.fromHandlers(
        handleError: (error, stack, sink) {
          sink.add(Left(ServerFailure(error.toString())));
        },
      ));
    } catch (e) {
      // in case constructing the stream throws synchronously
      return Stream.value(Left(ServerFailure(e.toString())));
    }
  }
}
