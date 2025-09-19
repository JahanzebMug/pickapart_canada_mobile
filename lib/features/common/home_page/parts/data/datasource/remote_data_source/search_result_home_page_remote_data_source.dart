// ignore_for_file: deprecated_member_use

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/common_strings.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/network/dio_client.dart';
import 'package:picksapart/core/network/list_api.dart';
import 'package:picksapart/features/common/home_page/parts/data/datasource/local_data_source/get_inventory_local_data_source.dart';
import 'package:picksapart/features/common/home_page/parts/data/datasource/local_data_source/get_make_model_local_data_source.dart';
import 'package:picksapart/features/common/home_page/parts/data/datasource/local_data_source/vehicle_parts_subparts_local_datasource.dart';
import 'package:picksapart/features/common/home_page/parts/data/model/inventry_category_model.dart';
import 'package:picksapart/features/common/home_page/parts/data/model/search_results_model.dart';
import 'package:picksapart/features/common/home_page/parts/data/model/send_part_request_model.dart';
import 'package:picksapart/features/common/home_page/parts/data/model/set_part_impression_model.dart';
import 'package:picksapart/features/common/home_page/parts/data/model/vehicle_make_model.dart';
import 'package:picksapart/features/common/home_page/parts/data/model/vehicle_parts_model.dart';
import 'package:picksapart/features/common/home_page/parts/data/model/vin_scanned_model.dart';

abstract interface class SearchResultHomePageDataSource {
  Future<VehicleModelResponse> getVehicleMakeModel();

  Future<InventoryCategoryModel> getInventoryCategory();

  Future<VehiclePartsModel> getPartCategorise();
  Future<SetPartImpressionModel> setPartImpression({
    required String doerId,
    required String partId,
    required String vendId,
    required String accId,
    required String type,
    required int value,
  });
  Future<SearchResultModel> getSearchResults({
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

  Future<VinScanModel> getVinScannedResult({
    required String vinNumber,
  });

  Future<SendPartRequestModel> sendPartRequest({
    required String partId,
    required String vendorId,
    required String sendorAccId,
    required String message,
  });
}

class SearchResultHomePageDataSourceImple
    implements SearchResultHomePageDataSource {
  final DioClient dioClient;
  final VehicleMakeModelLocalDataSource local;
  final VehiclePartsLocalDataSource partsLocal;
  final InventoryCategoryLocalDataSource inventoryLocal;

  SearchResultHomePageDataSourceImple(
      {required this.dioClient,
      required this.local,
      required this.partsLocal,
      required this.inventoryLocal});

  @override
  Future<VehicleModelResponse> getVehicleMakeModel() async {
    final cached = local.getCached();
    if (cached != null) return cached;

    const url = ListAPI.getVehicleMakeModel;
    final result = await dioClient.getRequest(url, converter: (response) {
      return VehicleModelResponse.fromJson(response);
    });

    return result.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (makesModelRes) async {
        if (makesModelRes.status == false) {
          throw ServerException(false, makesModelRes.message);
        } else {
          await local.cache(makesModelRes);
          return makesModelRes;
        }
      },
    );
  }

  @override
  Future<InventoryCategoryModel> getInventoryCategory() async {
    // 1) cache-first
    final cached = inventoryLocal.getCached();
    if (cached != null) return cached;

    const url = ListAPI.inventoryType;

    // 2) API with converter (cache RAW)
    final result = await dioClient.getRequest(url, converter: (response) {
      if (response is Map<String, dynamic>) {
        inventoryLocal.cacheRaw(response);
      }
      return InventoryCategoryModel.fromJson(response);
    });

    // 3) fold
    return result.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (inv) async {
        if (inv.status == false) {
          throw ServerException(false, "Something Went Wrong");
        }
        return inv;
      },
    );
  }

  @override
  Future<VehiclePartsModel> getPartCategorise() async {
    final cached = partsLocal.getCached();
    if (cached != null) return cached;

    const url = ListAPI.getPartsCategory;
    final result = await dioClient.getRequest(url, converter: (response) {
      if (response is Map<String, dynamic>) {
        partsLocal.cacheRaw(response);
      }
      return VehiclePartsModel.fromJson(response);
    }, isIsolate: false);

    return result.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (partsCategory) async {
        if (partsCategory.status == false) {
          throw ServerException(false, partsCategory.message);
        }
        return partsCategory;
      },
    );
  }

  @override
  Future<SearchResultModel> getSearchResults(
      {required int pageNo,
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
      required String inventoryClass}) async {
    // Construct the data map with the new keys.
    Map<String, dynamic> data = {
      "page": pageNo,
      "per_page": pageLength,
      "make_id": makeId,
      "model_id": modelId,
      "cat_id": partId,
      "part_name_id": subPartId,
      "year": year,
      "state_name": stateName,
      "sort_by": sortBy,
      "location": country,
      "country": location,
      // "long": long,
      // "lat": lat,
      "dis_value": disValue,
      "inve_class": inventoryClass
    };

    var url = ListAPI.getSearchResults;

    final result =
        await dioClient.postRequest(url, data: data, converter: (response) {
      return SearchResultModel.fromJson(response);
    });

    return result.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (searchResult) async {
        if (searchResult.status == false) {
          throw ServerException(false, searchResult.message);
        } else {
          return searchResult;
        }
      },
    );
  }

  @override
  Future<SetPartImpressionModel> setPartImpression({
    required String doerId,
    required String partId,
    required String vendId,
    required String accId,
    required String type,
    required int value,
  }) async {
    Map<String, dynamic> data = {
      "doer_id": doerId,
      "part_id": partId,
      "vend_id": vendId,
      "acc_id": accId,
      "type": type,
      "value": value
    };
    var url = ListAPI.setPartImpression;

    final result =
        await dioClient.postRequest(url, data: data, converter: (response) {
      return SetPartImpressionModel.fromJson(response);
    });

    return result.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (setPartImpression) async {
        if (setPartImpression.status == false) {
          throw ServerException(false, setPartImpression.message);
        } else {
          return setPartImpression;
        }
      },
    );
  }

  @override
  Future<VinScanModel> getVinScannedResult({required String vinNumber}) async {
    const String url = "https://api.vehicledatabases.com/vin-decode/";

    try {
      final response = await dioClient.dio.get(
        "$url$vinNumber",
        options: Options(
          headers: {
            "x-AuthKey": VINNUMBER_AUTH_KEY,
          },
        ),
      );

      debugPrint("API Response for VIN: $vinNumber => ${response.data}");

      if (response.statusCode == 200) {
        final vinScanModel = VinScanModel.fromJson(response.data);
        return vinScanModel;
      } else {
        final message = response.data['message'] ?? 'Unknown error occurred';
        throw ServerException(false, "$message");
      }
    } on DioError catch (e) {
      if (e.response != null) {
        final statusCode = e.response?.statusCode;
        final message = e.response?.data['message'] ?? 'An error occurred';

        debugPrint("DioError Response: $statusCode - $message");

        throw ServerException(false, "Error $statusCode: $message");
      } else {
        debugPrint("DioError: ${e.message}");
        throw ServerException(false, e.message ?? 'Unknown network error');
      }
    } catch (e, stackTrace) {
      debugPrint("Unexpected Error: $e");
      debugPrint(stackTrace.toString());

      throw ServerException(false, e.toString());
    }
  }

  @override
  Future<SendPartRequestModel> sendPartRequest(
      {required String partId,
      required String vendorId,
      required String sendorAccId,
      required String message}) async {
    Map<String, dynamic> data = {
      "part_id": partId,
      "vend_id": vendorId,
      "sender_acc_id": sendorAccId,
      "message": message,
    };
    var url = ListAPI.sendPartRequest;

    final result =
        await dioClient.postRequest(url, data: data, converter: (response) {
      return SendPartRequestModel.fromJson(response);
    });

    return result.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (setPartImpression) async {
        if (setPartImpression.status == false) {
          throw ServerException(false, setPartImpression.message);
        } else {
          return setPartImpression;
        }
      },
    );
  }
}
