// ignore_for_file: depend_on_referenced_packages

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:http_parser/http_parser.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/network/dio_client.dart';
import 'package:picksapart/core/network/list_api.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/datasource/local_data_source/get_inventory_local_datasource.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/datasource/local_data_source/make_model_local_datasource.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/datasource/local_data_source/vendor_all_parts_local_data_source.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/datasource/local_data_source/vendor_parts_local_datasource.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/model/part_listing/add_part_images_model.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/model/part_listing/add_part_model.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/model/part_listing/all_parts_model.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/model/part_listing/inventry_category_model.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/model/part_listing/part_update_model.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/model/part_listing/vehicle_make_model.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/model/part_listing/vehicle_parts_model.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/model/part_listing/part_listing_channel_access_model.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/model/shared/vendor_all_parts_model.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/model/shared/vendor_notification_model.dart';

abstract interface class VendorPartListindDataSource {
  Future<VehicleMakeModel> getVehicleMakeModel();

  Future<InventoryCategoryModel> getInventoryCategory(
      {required String vendorID});

  Future<VehiclePartsModel> getPartCategorise();

  Future<AddPartModel> addParts({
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

  Future<AddPartImagesModel> addPartsImages({
    required Map<String, String> protocolJson,
    required Uint8List partsImages,
  });

  /// ============  FOR GETTING CHANNEL ACCESS FOR PART LISTING
  Future<GetPartListChannelAccessModel> getPartListingChannelAccess({
    required String vendorId,
    required String operation,
    required String channelName,
  });

  ///   FOR GETTING ALL PARTS FROM API
  ///
  Future<AllPArtsModel> getAllParts();

  // ================ UPDATE PARTS
  Future<PartUpdateModel> updatePart({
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

  ///. FECH ALL VENDOR LISTED PARTS

  Future<VendorAllPartsModel> fetchAllVendorListedParts({
    required String vendorId,
    required bool isOverview,
    required int perPage,
    required int page,
  });

  /// =============== VENDOR NOTIFICATIONS
  Stream<List<VendorAppNotificationModel>> watchVendorNotifications({
    required String vendorId,
    int limit = 50,
  });
}

class VendorPartListindDataSourceImple implements VendorPartListindDataSource {
  final DioClient dioClient;
  VendorInventoryCategoryLocalDataSource vendorInventoryCategoryLocalDataSource;
  final VehiclePartsLocalDataSource vehiclePartsLocalDataSource;
  VendorVehicleMakeModelLocalDataSource vehicleMakeModelLocalDataSource;

  VendorPartsAllPartsDataCache vendorPartsAllPartsDataCache;

  VendorPartListindDataSourceImple(
      {required this.dioClient,
      required this.vendorInventoryCategoryLocalDataSource,
      required this.vehiclePartsLocalDataSource,
      required this.vehicleMakeModelLocalDataSource,
      required this.vendorPartsAllPartsDataCache});

  @override
  Future<VehicleMakeModel> getVehicleMakeModel() async {
    // 1️⃣ Check cache
    final cached = vehicleMakeModelLocalDataSource.getCached();
    if (cached != null &&
        vehicleMakeModelLocalDataSource.isFresh(
            ttl: const Duration(hours: 12))) {
      debugPrint("📦 Returning VehicleMakeModel from cache");
      return cached;
    }

    // 2️⃣ If no cache or expired → Call API
    debugPrint("🌐 Fetching VehicleMakeModel from API");
    var url = ListAPI.getVehicleMakeModel;

    final result = await dioClient.getRequest(
      url,
      converter: (response) => VehicleMakeModel.fromJson(response),
    );

    // 3️⃣ Handle API result
    return await result.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (makesModelRes) async {
        if (makesModelRes.status == false) {
          throw ServerException(false, makesModelRes.message);
        } else {
          // 4️⃣ Save to cache
          await vehicleMakeModelLocalDataSource.cache(makesModelRes);
          return makesModelRes;
        }
      },
    );
  }

  final Duration _invCacheTtl = const Duration(hours: 12);
  @override
  Future<InventoryCategoryModel> getInventoryCategory({
    required String vendorID,
  }) async {
    final cached = vendorInventoryCategoryLocalDataSource.getCached(vendorID);
    if (cached != null &&
        vendorInventoryCategoryLocalDataSource.isFresh(vendorID,
            ttl: _invCacheTtl)) {
      return cached;
    }

    final url = "${ListAPI.getVendorInventorys}?vend_id=$vendorID";

    final result = await dioClient.getRequest(url, converter: (response) {
      return InventoryCategoryModel.fromJson(response);
    });

    return result.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (getVendorInventory) async {
        if (getVendorInventory.status == false) {
          throw ServerException(false, "Something Went Wrong");
        } else {
          await vendorInventoryCategoryLocalDataSource.cacheRaw(
            vendorID,
            getVendorInventory.toJson(),
          );
          return getVendorInventory;
        }
      },
    );
  }

  final Duration _partsCacheTtl = const Duration(hours: 12);
  @override
  Future<VehiclePartsModel> getPartCategorise() async {
    final cached = vehiclePartsLocalDataSource.getCached();
    final fresh = vehiclePartsLocalDataSource.isFresh(ttl: _partsCacheTtl);
    if (cached != null && fresh) {
      if (kDebugMode) {
        debugPrint('✅ getPartCategorise: served from cache');
      }
      return cached;
    }

    const url = ListAPI.getPartsCategory;

    final result = await dioClient.getRequest(url, converter: (response) {
      return VehiclePartsModel.fromJson(response);
    });

    return result.fold(
      (failure) async {
        if (cached != null) {
          if (kDebugMode) {
            debugPrint('⚠️ API failed, serving stale cache for parts category');
          }
          return cached;
        }
        throw ServerException(false, failure.toString());
      },
      (partsCategory) async {
        if (partsCategory.status == false) {
          if (cached != null) return cached;
          throw ServerException(false, partsCategory.message);
        }

        await vehiclePartsLocalDataSource.cacheRaw(partsCategory.toJson());

        if (kDebugMode) {
          debugPrint('💾 getPartCategorise: cached fresh response');
        }
        return partsCategory;
      },
    );
  }

  @override
  Future<AddPartModel> addParts(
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
    var url = ListAPI.addParts;

    Map<String, dynamic> data = {
      "vend_id": vendId,
      "sub_ven_id": subVenId,
      "inve_id": inveId,
      "make_id": makeId,
      "model_id": modelId,
      "cat_id": catId,
      "sub_cat_id": subCatId,
      "year": year,
      "description": description,
      "sale_price": salePrice,
      "retail_price": retailPrice,
      "stock_id": stockId,
      "quantity": quantity,
    };

    final result =
        await dioClient.postRequest(url, data: data, converter: (response) {
      return AddPartModel.fromJson(response);
    });

    return result.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (addPartsResponse) async {
        if (addPartsResponse.status != "success") {
          throw ServerException(false, addPartsResponse.message);
        } else {
          return addPartsResponse;
        }
      },
    );
  }

  @override

  //////
  Future<AddPartImagesModel> addPartsImages(
      {required Map<String, String> protocolJson,
      required Uint8List partsImages}) async {
    try {
      Dio dio = Dio();

      String token = MainBoxMixin.mainBox?.get(MainBoxKeys.token.name) ?? "";

      // var uuid = const Uuid();
      // String requestId = uuid.v4();

      if (partsImages.isEmpty) {
        throw Exception('Parts  file is empty.');
      }

      FormData formData = FormData.fromMap({
        'upload_protocol': protocolJson['upload_protocol'],
        'part_images': MultipartFile.fromBytes(
          partsImages,
          filename: 'part_images.zip',
          contentType: MediaType('application', 'zip'),
        ),
      });

      debugPrint("Form data: $formData");

      final headers = {
        'Content-Type': 'multipart/form-data',
        'Authorization': token,
      };
      Response response = await dio.post(
        "https://api-files-magangment-service.pick-a-part.ca/api/uploadPartsImage",
        data: formData,
        options: Options(
          headers: headers,
        ),
      );

      // Debugging the response
      debugPrint('Response status: ${response.statusCode}');
      debugPrint('Response data: ${response.data}');
      debugPrint('Response headers: ${response.headers}');
      debugPrint('Response request: ${response.requestOptions}');

      return AddPartImagesModel.fromJson(response.data);
    } catch (e) {
      throw ServerException(false, e.toString());
    }
  }

  /// -----------------  GET PART LISTING CHANNEL ACCESS
  @override
  Future<GetPartListChannelAccessModel> getPartListingChannelAccess(
      {required String vendorId,
      required String operation,
      required String channelName}) async {
    var url = "https://api-vendor-service.pick-a-part.ca/api/live-stream";

    Map<String, dynamic> data = {
      "vendor_id": vendorId,
      "operation": 1,
      "channel_name": channelName
    };

    final result =
        await dioClient.postRequest(url, data: data, converter: (response) {
      return GetPartListChannelAccessModel.fromJson(response);
    });

    return result.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (channelAccessResponse) async {
        if (channelAccessResponse.status == false) {
          throw ServerException(false, channelAccessResponse.message);
        } else {
          return channelAccessResponse;
        }
      },
    );
  }

  @override
  Future<AllPArtsModel> getAllParts() async {
    const url = ListAPI.getAllParts;

    try {
      final response = await dioClient.getRequest(url, converter: (res) {
        final firstKey = res.keys.first;
        final actualData = res[firstKey];

        return AllPArtsModel.fromJson(actualData);
      });

      return response.fold(
        (failure) => throw ServerException(false, failure.toString()),
        (allParts) async {
          return allParts;
        },
      );
    } catch (e) {
      debugPrint("❌ Exception in getAllParts: $e");
      throw ServerException(false, e.toString());
    }
  }

  // ============== UPDATE PARTS
  @override
  Future<PartUpdateModel> updatePart({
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
    const url = ListAPI.updatePart; // Define this endpoint in ListAPI

    final Map<String, dynamic> data = {
      "part_id": partId,
      "vend_id": vendId,
      "sub_ven_id": subVenId,
      "inve_id": inveId,
      "make_id": makeId,
      "model_id": modelId,
      "cat_id": catId,
      "sub_cat_id": subCatId,
      "year": year,
      "description": description,
      "sale_price": salePrice,
      "retail_price": retailPrice,
      "quantity": quantity
    };

    final result = await dioClient.postRequest(
      url,
      data: data,
      converter: (response) {
        return PartUpdateModel.fromJson(response);
      },
    );

    return result.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (updateResponse) async {
        return updateResponse;
      },
    );
  }

  // ======= FETCH OVERVIEW PARTS VIA WEBSOCKET; SAVE TOP-3 VIA INJECTED CACHE

  @override
  Future<VendorAllPartsModel> fetchAllVendorListedParts({
    required String vendorId,
    required bool isOverview,
    required int perPage,
    required int page,
  }) async {
    final url = isOverview
        ? "${ListAPI.fetchAllOverViewParts}?vend_id=$vendorId&per_page=$perPage&page=$page"
        : "${ListAPI.fetchAllPartlistingParts}?vend_id=$vendorId&per_page=$perPage&page=$page";

    try {
      final response = await dioClient.postRequest(
        url,
        converter: (res) {
          return VendorAllPartsModel.fromJson(res);
        },
      );

      return response.fold(
        (failure) => throw ServerException(false, failure.toString()),
        (allListedParts) async {
          return allListedParts;
        },
      );
    } catch (e) {
      debugPrint("❌ Exception in getAllParts: $e");
      throw ServerException(false, e.toString());
    }
  }

  ///////. ========= VENDOR ALL NOTIFICATIONS
  @override
  Stream<List<VendorAppNotificationModel>> watchVendorNotifications({
    required String vendorId,
    int limit = 50,
  }) {
    final fs = FirebaseFirestore.instance;

    final q = fs
        .collection('fcm_messages')
        .where('vend_id', isEqualTo: vendorId)
        .orderBy('created_at', descending: true)
        .limit(limit);

    return q.snapshots().map(
          (snap) => snap.docs.map(VendorAppNotificationModel.fromDoc).toList(),
        );
  }
}
