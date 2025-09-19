// vendor_dashboard_bloc.dart
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:equatable/equatable.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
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
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/use_cases/part_listing_usecases/add_part_images_usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/use_cases/part_listing_usecases/add_parts_usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/use_cases/part_listing_usecases/all_parts_usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/use_cases/part_listing_usecases/get_inventroy_category_usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/use_cases/part_listing_usecases/get_part_category_use_case.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/use_cases/part_listing_usecases/vehicle_make_model_usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/use_cases/part_listing_usecases/part_listing_channel_access_usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/use_cases/shared/all_vendor_listed_part_usecase.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/use_cases/shared/vendor_notification_usecase.dart';

import '../../../domain/use_cases/part_listing_usecases/update_part_usecase.dart';

part 'part_listing_event.dart';
part 'part_listing_state.dart';

enum DashboardItem { overview, allParts, addNewParts }

enum AddPartStep {
  selectCategory,
  selectYear,
  selectMake,
  selectPart,
  uploadPartsPic,
  useDescription,
  addRetailWholesalePrice,
  addQuantity,
  uploadQAR,
  listingPreview
}

class PartListingBloc extends Bloc<PartListingEvent, PartListingState> {
  final CarMakeModelUseCase _carMakeModelUseCase;
  final GetInventoryUseCase _getInventoryUseCase;
  final GetPartCategoryUseCase _getPartCategoryUseCase;
  final AddPartUseCaseCase _addPartUseCaseCase;

  final AddPartImagesUseCase _addPartImagesUseCase;

  final GetPartListingChannelAccessUseCase _partListingChannelAccessUseCase;
  final AllPartsUseCase _allPartsUseCase;

  final UpdatePartUseCase _updatePartUseCase;

  final VendorAllListedPartsUseCase _vendorAllListedPartsUseCase;
  final WatchVendorNotificationsUseCase _watchVendorNotificationsUseCase;
  StreamSubscription<Either<Failure, List<VendorAppNotificationEntity>>>?
      _vendorNotifsSub;

  PartListingBloc({
    required CarMakeModelUseCase carMakeModelUseCase,
    required GetInventoryUseCase getInventoryUseCase,
    required GetPartCategoryUseCase getPartCategoryUseCase,
    required AddPartUseCaseCase addPartUseCaseCase,
    required AddPartImagesUseCase addPartImagesUseCaseCase,
    required GetPartListingChannelAccessUseCase partListingChannelAccessUseCase,
    required UpdatePartUseCase updatePartUseCase, // <-- NEW
    required AllPartsUseCase allPartsUseCase,
    required VendorAllListedPartsUseCase vendorAllListedPartsUseCase,
    required WatchVendorNotificationsUseCase watchVendorNotificationsUseCase,
  })  : _carMakeModelUseCase = carMakeModelUseCase,
        _getPartCategoryUseCase = getPartCategoryUseCase,
        _getInventoryUseCase = getInventoryUseCase,
        _addPartUseCaseCase = addPartUseCaseCase,
        _addPartImagesUseCase = addPartImagesUseCaseCase,
        _partListingChannelAccessUseCase = partListingChannelAccessUseCase,
        _allPartsUseCase = allPartsUseCase,
        _updatePartUseCase = updatePartUseCase, // <-- NEW

        _vendorAllListedPartsUseCase = vendorAllListedPartsUseCase,
        _watchVendorNotificationsUseCase = watchVendorNotificationsUseCase,
        super(const VendorDashboardInitialState()) {
    ///  FOR API OF MAKE MODEL INVENTORY CATEGORISE AND PARTS CATEGORISE
    on<FetchVehiclesMakeModelEvent>(_getVehicleMakeModel);
    on<FetchInventoryCategoryEvent>(_getVehiclInventoryCategory);
    on<FetchPartsCatgoryEvent>(_getVehiclPartCategory);

    on<AddPartsEvent>(_addParts);

    on<AddPartsImagesEventEvent>(_addPartsImages);

    on<UpdatePartsImagesEventEvent>(_updatePartsImages);

    on<GetPartListingChannelAccessEvent>(_getPartListingChannelAccess);
    on<GetAllPartsListingEvent>(_fetchAllParts);

    on<UpdatePartEvent>(_updatePart);

    on<FetchVendorListedPartsEvent>(_fetchVendorListedParts);

    //============ VENDOR NOTIFICATIONS
    on<WatchVendorNotificationsEvent>(_watchVendorNotifications);
    on<StopWatchVendorNotificationsEvent>(_stopWatchVendorNotifications);
  }

  @override
  Future<void> close() async {
    await _vendorNotifsSub?.cancel();

    return super.close();
  }
  // ===============  FOR CALLING API CAR MAKE MODEL

  Future<void> _getVehicleMakeModel(
      FetchVehiclesMakeModelEvent event, Emitter<PartListingState> emit) async {
    emit(VehicleMakeModelLoading());

    final result = await _carMakeModelUseCase(const NoParamsMM());

    result.fold(
      (failure) {
        emit(VehicleMakeModelError(message: _mapFailureToMessage(failure)));
      },
      (carMakeModelRes) async {
        if (carMakeModelRes.status == false) {
          emit(VehicleMakeModelError(message: carMakeModelRes.message));
        } else {
          emit(VehicleMakeModelLoaded(vehicleResponse: carMakeModelRes));
        }
      },
    );
    return;
  }

// ===============  FOR CALLING API FOR INVETORY CATEGORY

  Future<void> _getVehiclInventoryCategory(
      FetchInventoryCategoryEvent event, Emitter<PartListingState> emit) async {
    emit(InventoryCategoryLoading());

    final result = await _getInventoryUseCase(
        GetInventoryCategoryParams(vendorID: event.vendorID));

    result.fold(
      (failure) {
        emit(InventoryCategoryError(message: _mapFailureToMessage(failure)));
      },
      (getInventoryRes) async {
        if (getInventoryRes.status == false) {
          emit(const InventoryCategoryError(message: "Something Wnet Wrong"));
        } else {
          emit(InventoryCategoryLoaded(inventoryCategoryRes: getInventoryRes));
        }
      },
    );
    return;
  }

  // ===============  FOR CALLING API FOR INVETORY CATEGORY

  Future<void> _getVehiclPartCategory(
      FetchPartsCatgoryEvent event, Emitter<PartListingState> emit) async {
    emit(PartCategoryLoading());

    final result = await _getPartCategoryUseCase(const NoParams());

    result.fold(
      (failure) {
        emit(PartCategoryError(message: _mapFailureToMessage(failure)));
      },
      (partCategoryRes) async {
        if (partCategoryRes.status == false) {
          emit(PartCategoryError(message: partCategoryRes.message));
        } else {
          emit(PartCategoryLoaded(partsCategory: partCategoryRes));
        }
      },
    );
    return;
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is MachineFailure) {
      return failure.message;
    } else {
      return 'Unexpected error occurred';
    }
  }

  // ===============  FOR CALLING API FOR INVETORY CATEGORY

  Future<void> _addParts(
      AddPartsEvent event, Emitter<PartListingState> emit) async {
    emit(AddPartsLoading());

    final result = await _addPartUseCaseCase(AddPartParams(
        vendId: event.vendId,
        subVenId: event.subVenId,
        inveId: event.inveId,
        makeId: event.makeId,
        modelId: event.modelId,
        catId: event.catId,
        subCatId: event.subCatId,
        year: event.year.toString(),
        description: event.description,
        salePrice: event.salePrice,
        retailPrice: event.retailPrice,
        quantit: event.quantit,
        stockId: event.stockId));

    result.fold(
      (failure) {
        emit(AddPartsError(message: _mapFailureToMessage(failure)));
      },
      (addPartRes) async {
        if (addPartRes.status != "success") {
          emit(AddPartsError(message: addPartRes.message));
        } else {
          emit(AddPartsLoaded(addPartEntity: addPartRes));
        }
      },
    );
    return;
  }

  // ===============  FOR CALLING API FOR INVETORY CATEGORY

  Future<void> _addPartsImages(
      AddPartsImagesEventEvent event, Emitter<PartListingState> emit) async {
    emit(AddPartsImagesLoading());

    Map<String, String> protocolJson = _createUploadProtocolJson(
      vendorId: VendorSessionController().vandorId,
      inventoryId: VendorSessionController().selectedCategoryId,
      partId: event.partId,
    );

    var partImages = await compressFilesToZIP(event.images, emit);

    final result = await _addPartImagesUseCase(AddPartImagesParams(
        partImages: partImages, protocolJson: protocolJson));

    result.fold(
      (failure) {
        emit(AddPartsImagesError(message: _mapFailureToMessage(failure)));
      },
      (addPartImagesRes) async {
        if (addPartImagesRes.status == false) {
          emit(AddPartsImagesError(message: addPartImagesRes.message));
        } else {
          emit(AddPartsImagesLoaded(addPartImagesEntity: addPartImagesRes));
        }
      },
    );
    return;
  }

  // ===============  Updating PartsImages
  Future<void> _updatePartsImages(
      UpdatePartsImagesEventEvent event, Emitter<PartListingState> emit) async {
    emit(AddPartsImagesLoading());

    Map<String, String> protocolJson = _createUploadProtocolJson(
      vendorId: event.vendorId,
      inventoryId: event.inventoryId,
      partId: event.partId,
    );

    debugPrint("**************************** VENDOR ID ${event.vendorId}");
    debugPrint("**************************** part ID ${event.partId}");
    debugPrint(
        "**************************** INVENTORY ID ID ${event.inventoryId}");

    var partImages = await compressFilesToZIP(event.images, emit);

    final result = await _addPartImagesUseCase(AddPartImagesParams(
        partImages: partImages, protocolJson: protocolJson));

    result.fold(
      (failure) {
        emit(AddPartsImagesError(message: _mapFailureToMessage(failure)));
      },
      (addPartImagesRes) async {
        if (addPartImagesRes.status == false) {
          emit(AddPartsImagesError(message: addPartImagesRes.message));
        } else {
          emit(AddPartsImagesLoaded(addPartImagesEntity: addPartImagesRes));
        }
      },
    );
    return;
  }

  Future<Uint8List> compressFilesToZIP(
    List<PlatformFile> files,
    Emitter<PartListingState> emit, {
    String? password, // Not used unless you implement custom encryption
  }) async {
    emit(AddPartsImagesLoading());

    try {
      final encoder = ZipEncoder();
      final archive = Archive();

      for (var file in files) {
        Uint8List fileData;

        if (file.bytes != null) {
          // Use in-memory bytes (web or small files)
          fileData = file.bytes!;
        } else if (file.path != null) {
          // Read from file path (most common on mobile)
          fileData = await File(file.path!).readAsBytes();
        } else {
          continue; // Skip if no usable data
        }

        final archiveFile = ArchiveFile(file.name, fileData.length, fileData);
        archive.addFile(archiveFile);
      }

      final List<int> zipData = encoder.encode(archive, level: 9);
      return Uint8List.fromList(zipData);
    } catch (e) {
      emit(AddPartsImagesError(message: e.toString()));
      rethrow;
    }
  }

  /// =================
  Map<String, String> _createUploadProtocolJson({
    String? vendorId,
    String? inventoryId,
    String? partId,
  }) {
    final protocol = {
      "vend_id": vendorId ?? "",
      "inve_id": inventoryId ?? "",
      "part_id": partId ?? "",
    };

    return {
      'upload_protocol': jsonEncode(protocol),
    };
  }

  /// ================  GET PART LISTING CHANNEL ACCESS

  Future<void> _getPartListingChannelAccess(
      GetPartListingChannelAccessEvent event,
      Emitter<PartListingState> emit) async {
    emit(GetPArtListingChannelAccessLoading());

    final result = await _partListingChannelAccessUseCase(
        PartListingOverviewParams(
            vendorId: event.vendorId,
            operation: event.operation,
            channelName: event.channelName));

    result.fold(
      (failure) {
        emit(GetPArtListingChannelAccessError(
            message: _mapFailureToMessage(failure)));
      },
      (partListingchannelAccess) async {
        if (partListingchannelAccess.status == false) {
          emit(GetPArtListingChannelAccessError(
              message: partListingchannelAccess.message));
        } else {
          emit(GetPArtListingChannelAccessLoaded(
              getPartListChannelAccessEntity: partListingchannelAccess));
        }
      },
    );
    return;
  }

  //  Fetch all parsts
  Future<void> _fetchAllParts(
      GetAllPartsListingEvent event, Emitter<PartListingState> emit) async {
    emit(GetAllPartsLoading());

    final result = await _allPartsUseCase(NoParamsParts());

    result.fold(
      (failure) {
        emit(GetAllPartsError(message: _mapFailureToMessage(failure)));
      },
      (partListingchannelAccess) async {
        emit(GetAllPartsLoaded(getAppPartsEntity: partListingchannelAccess));
      },
    );
    return;
  }

  // ===========UPDATE PARTS

  Future<void> _updatePart(
    UpdatePartEvent event,
    Emitter<PartListingState> emit,
  ) async {
    emit(UpdatePartLoading());

    try {
      final yearJson = jsonEncode(event.year
          .asMap()
          .entries
          .map((e) => {"year${e.key + 1}": e.value.toString()})
          .toList());

      final result = await _updatePartUseCase(UpdatePartParams(
          partId: event.partId,
          vendId: event.vendId,
          subVenId: event.subVenId,
          inveId: event.inveId,
          makeId: event.makeId,
          modelId: event.modelId,
          catId: event.catId,
          subCatId: event.subCatId,
          year: yearJson.toString(),
          description: event.description,
          salePrice: event.salePrice,
          retailPrice: event.retailPrice,
          quantity: event.quantity));

      result.fold(
        (failure) {
          emit(UpdatePartError(message: _mapFailureToMessage(failure)));
        },
        (updateRes) async {
          emit(UpdatePartLoaded(partUpdateEntity: updateRes));
        },
      );
    } catch (e) {
      emit(UpdatePartError(message: "Unexpected error: ${e.toString()}"));
    }
  }

  //. FECTCH ALL VENDOR LISTED PARTS

  Future<void> _fetchVendorListedParts(
    FetchVendorListedPartsEvent e,
    Emitter<PartListingState> emit,
  ) async {
    final isLoadMore = e.page > 1;
    emit(VendorListedPartsLoading(isLoadMore: isLoadMore));

    final res = await _vendorAllListedPartsUseCase(
      VendorAllListedPartsParams(
          vnedorId: e.vendorId,
          isoverView: e.isOverview,
          perPage: e.perPage,
          page: e.page,
          pageUrl: e.pageUrl ?? ""),
    );

    res.fold(
      (failure) => emit(
        VendorListedPartsError(
          _mapFailureToMessage(failure),
          isLoadMore: isLoadMore,
        ),
      ),
      (entity) {
        final bool canLoadMore = entity.currentPage < entity.lastPage;

        emit(VendorListedPartsLoaded(
          data: entity,
          canLoadMore: canLoadMore,
        ));
      },
    );
  }

  // =========== VENDOR NOTIFICATIONS

  // 3) Add these handlers inside PartListingBloc
  Future<void> _watchVendorNotifications(
    WatchVendorNotificationsEvent event,
    Emitter<PartListingState> emit,
  ) async {
    emit(const VendorNotificationsLoading());

    // cancel previous stream if any
    await _vendorNotifsSub?.cancel();

    _vendorNotifsSub = _watchVendorNotificationsUseCase(
      WatchVendorNotificationsParams(
        vendorId: event.vendorId,
        limit: event.limit,
      ),
    ).listen((either) {
      either.fold(
        (fail) => emit(VendorNotificationsError(_mapFailureToMessage(fail))),
        (items) => emit(VendorNotificationsLoaded(items: items)),
      );
    }, onError: (e, st) {
      emit(VendorNotificationsError(e.toString()));
    });
  }

  Future<void> _stopWatchVendorNotifications(
    StopWatchVendorNotificationsEvent event,
    Emitter<PartListingState> emit,
  ) async {
    await _vendorNotifsSub?.cancel();
    _vendorNotifsSub = null;
  }
}
