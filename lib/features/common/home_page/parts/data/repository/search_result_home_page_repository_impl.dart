import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/common/home_page/parts/data/datasource/remote_data_source/search_result_home_page_remote_data_source.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/inventory_category_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/search_result_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/send_part_request_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/set_part_impression_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/vehicle_make_model_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/vehicle_parts_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/vin_scaned_entiy.dart';
import 'package:picksapart/features/common/home_page/parts/domain/repositories/search_results_home_page_repository.dart';

class SearchResultHomePageRepositoryIml
    implements SearchResultsHomePageRepository {
  final SearchResultHomePageDataSource searchResultHomePageDataSource;

  SearchResultHomePageRepositoryIml(
      {required this.searchResultHomePageDataSource});
  @override
  Future<Either<Failure, VehicleModelEntity>> getVehicleMakeModel() async {
    try {
      final result = await searchResultHomePageDataSource.getVehicleMakeModel();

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
  Future<Either<Failure, InventoryCategoryEntity>>
      getInventoryCategory() async {
    try {
      final result =
          await searchResultHomePageDataSource.getInventoryCategory();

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
      final result = await searchResultHomePageDataSource.getPartCategorise();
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
  Future<Either<Failure, SearchResultEntity>> getSearchResults({
    required int pageNo,
    required int pageLength,
    required String makeId,
    required String modelId,
    required String year,
    required String partId,
    required String subPartId,
    required String inventoryClass,
    required String stateName,
    required String sortBy,
    required String location,
    required String country,
    required String long,
    required String lat,
    required String disValue,
  }) async {
    try {
      final result = await searchResultHomePageDataSource.getSearchResults(
        pageNo: pageNo,
        pageLength: pageLength,
        makeId: makeId,
        modelId: modelId,
        year: year,
        partId: partId,
        subPartId: subPartId,
        inventoryClass: inventoryClass,
        stateName: stateName,
        sortBy: sortBy,
        location: location,
        country: country,
        long: long,
        lat: lat,
        disValue: disValue,
      );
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
  Future<Either<Failure, SetPartImpressionEntity>> setPartImpression(
      {required String doerId,
      required String partId,
      required String vendId,
      required String accId,
      required String type,
      required int value}) async {
    try {
      final result = await searchResultHomePageDataSource.setPartImpression(
          doerId: doerId,
          partId: partId,
          vendId: vendId,
          accId: accId,
          type: type,
          value: value);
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
  Future<Either<Failure, VinScanEntity>> getVinScannedResult(
      {required String vinNumber}) async {
    try {
      final result = await searchResultHomePageDataSource.getVinScannedResult(
          vinNumber: vinNumber);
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
  Future<Either<Failure, SendPartRequestEntity>> sendPartRequest(
      {required String partId,
      required String vendorId,
      required String sendorAccId,
      required String message}) async {
    try {
      final result = await searchResultHomePageDataSource.sendPartRequest(
          partId: partId,
          vendorId: vendorId,
          sendorAccId: sendorAccId,
          message: message);
      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }
}
