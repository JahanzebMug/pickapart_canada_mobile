// home_page_bloc.dart
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/inventory_category_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/search_result_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/send_part_request_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/set_part_impression_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/vehicle_make_model_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/vehicle_parts_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/vin_scaned_entiy.dart';
import 'package:picksapart/features/common/home_page/parts/domain/use_cases/get_inventroy_category_usecase.dart';
import 'package:picksapart/features/common/home_page/parts/domain/use_cases/get_part_category_use_case.dart';
import 'package:picksapart/features/common/home_page/parts/domain/use_cases/get_search_resut_use_case.dart';
import 'package:picksapart/features/common/home_page/parts/domain/use_cases/get_vin_scan_result.dart';
import 'package:picksapart/features/common/home_page/parts/domain/use_cases/send_part_request.dart';
import 'package:picksapart/features/common/home_page/parts/domain/use_cases/set_part_impression_usecase.dart';
import 'package:picksapart/features/common/home_page/parts/domain/use_cases/vehicle_make_model_usecase.dart';

part 'home_page_event.dart';
part 'home_page_state.dart';

class HomePageBloc extends Bloc<HomePageEvent, HomePageState> {
  final CarMakeModelUseCase _carMakeModelUseCase;
  final GetInventoryUseCase _getInventoryUseCase;
  final GetPartCategoryUseCase _getPartCategoryUseCase;
  final SetPartImpressionUseCase _setPartImpressionUseCase;
  final GetSearchResultsUseCase _getSearchResultsUseCase;
  final GetVinScannedResultUseCase _getVinScannedResultUseCase;
  final SendPartRequestUseCase _sendPartRequestUseCase;
  HomePageBloc({
    required CarMakeModelUseCase carMakeModelUseCase,
    required GetInventoryUseCase getInventoryUseCase,
    required GetPartCategoryUseCase getPartCategoryUseCase,
    required GetSearchResultsUseCase getSearchResultsUseCase,
    required SetPartImpressionUseCase setPartImpressionUseCase,
    required GetVinScannedResultUseCase getVinScannedResultUseCase,
    required SendPartRequestUseCase sendPartRequestUseCase,
  })  : _carMakeModelUseCase = carMakeModelUseCase,
        _getPartCategoryUseCase = getPartCategoryUseCase,
        _getInventoryUseCase = getInventoryUseCase,
        _getSearchResultsUseCase = getSearchResultsUseCase,
        _setPartImpressionUseCase = setPartImpressionUseCase,
        _getVinScannedResultUseCase = getVinScannedResultUseCase,
        _sendPartRequestUseCase = sendPartRequestUseCase,
        super(HomePageInitial()) {
    ///  FOR API OF MAKE MODEL INVENTORY CATEGORISE AND PARTS CATEGORISE
    on<FetchVehiclesMakeModelEvent>(_getVehicleMakeModel);
    on<FetchInventoryCategoryEvent>(_getVehiclInventoryCategory);
    on<FetchPartsCatgoryEvent>(_getVehiclPartCategory);
    on<FetchSearchResultsEvent>(_getSearchResults);
    on<SetPartImpressionEvent>(_setPartImpression);

    // -============== DROPDOWNS

    on<ChangeStatusEvent>(_onChangeStatusEvent);
    on<ChangeDistanceEvent>(_onChangeDistanceEvent);
    on<ChangeSortByEvent>(_onChangeSortByEvent);
    on<ScanVinNumberEvent>(_getVinScanResul);
    on<SendPartRequestEvent>(_sendPartRequest);
  }

  // ===============  FOR CALLING API CAR MAKE MODEL

  Future<void> _getVehicleMakeModel(
      FetchVehiclesMakeModelEvent event, Emitter<HomePageState> emit) async {
    emit(VehicleMakeModelLoading());

    final result = await _carMakeModelUseCase(const NoParams());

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
      FetchInventoryCategoryEvent event, Emitter<HomePageState> emit) async {
    emit(InventoryCategoryLoading());

    final result = await _getInventoryUseCase(NoParamsCC());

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
      FetchPartsCatgoryEvent event, Emitter<HomePageState> emit) async {
    emit(PartCategoryLoading());

    final result = await _getPartCategoryUseCase(const NoParamsParts());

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

  // ===============  FOR CALLING API FOR SEARCH RESULTS

  Future<void> _getSearchResults(
      FetchSearchResultsEvent event, Emitter<HomePageState> emit) async {
    emit(SearchResultsLoading());

    final result = await _getSearchResultsUseCase(GetSearchResultParams(
      pageNo: event.pageNo,
      pageLength: event.pageLength,
      makeId: event.makeId,
      modelId: event.modelId,
      partId: event.partId,
      subPartId: event.subPartId,
      inventoryClass: event.inventoryClass,
      year: event.year,
      stateName: event.stateName,
      sortBy: event.sortBy,
      location: event.location,
      country: event.country,
      long: event.long,
      lat: event.lat,
      disValue: event.disValue,
    ));

    result.fold(
      (failure) {
        emit(SearchResultsError(message: _mapFailureToMessage(failure)));
      },
      (searchResultRes) async {
        if (searchResultRes.status == false) {
          emit(SearchResultsError(message: searchResultRes.message));
        } else {
          emit(SearchResultsLoaded(searchResult: searchResultRes));
        }
      },
    );
  }

  // ===============  FOR CALLING API FOR SET PART IMPRESSION

  // Future<void> _setPartImpression(
  //     SetPartImpressionEvent event, Emitter<HomePageState> emit) async {
  //   final currentState = state;

  //   emit(SetPartsImpressionLoading());

  //   final result = await _setPartImpressionUseCase(SetPartImpressionParams(
  //       doerId: event.doerId,
  //       partId: event.partId,
  //       vendId: event.vendId,
  //       accId: event.accId,
  //       type: event.type,
  //       value: event.value));

  //   result.fold(
  //     (failure) {
  //       emit(SetPartsImpressionError(message: _mapFailureToMessage(failure)));
  //       if (currentState is SearchResultsLoaded) {
  //         emit(currentState); // Restore previous search results
  //       }
  //     },
  //     (setPartImpressionRes) async {
  //       if (setPartImpressionRes.status == false) {
  //         emit(const SetPartsImpressionError(message: "Something Went Wrong"));
  //       } else {
  //         emit(SetPartsImpressionLoaded(
  //             setPartImpressionEntity: setPartImpressionRes));
  //       }
  //       if (currentState is SearchResultsLoaded) {
  //         emit(currentState); // Restore previous search results
  //       }
  //     },
  //   );
  // }

  Future<void> _setPartImpression(
      SetPartImpressionEvent event, Emitter<HomePageState> emit) async {
    final currentState = state;

    // ✅ Only show loading if you're NOT in a view-dependent state
    final shouldShowLoading = currentState is! SearchResultsLoaded;

    if (shouldShowLoading) {
      emit(SetPartsImpressionLoading());
    }

    final result = await _setPartImpressionUseCase(SetPartImpressionParams(
      doerId: event.doerId,
      partId: event.partId,
      vendId: event.vendId,
      accId: event.accId,
      type: event.type,
      value: event.value,
    ));

    result.fold(
      (failure) {
        if (shouldShowLoading) {
          emit(SetPartsImpressionError(message: _mapFailureToMessage(failure)));
        }
        if (currentState is SearchResultsLoaded) {
          emit(currentState);
        }
      },
      (setPartImpressionRes) async {
        if (setPartImpressionRes.status == false) {
          if (shouldShowLoading) {
            emit(
                const SetPartsImpressionError(message: "Something Went Wrong"));
          }
        } else {
          if (shouldShowLoading) {
            emit(SetPartsImpressionLoaded(
                setPartImpressionEntity: setPartImpressionRes));
          }
        }

        if (currentState is SearchResultsLoaded) {
          emit(currentState);
        }
      },
    );
  }

  Future<void> _getVinScanResul(
      ScanVinNumberEvent event, Emitter<HomePageState> emit) async {
    emit(ScanVinNumberLoading());

    final result = await _getVinScannedResultUseCase(
        ScanVinParams(vinNumber: event.vinNumber));

    result.fold(
      (failure) {
        emit(ScanVinNumberError(message: _mapFailureToMessage(failure)));
      },
      (scanVin) async {
        if (scanVin.status != "success") {
          emit(const ScanVinNumberError(message: "Something went wrong"));
        } else {
          emit(ScanVinNumberLoaded(vinScanEntity: scanVin));
        }
      },
    );
  }

  /// ============== SEND PART REQUEST

  Future<void> _sendPartRequest(
      SendPartRequestEvent event, Emitter<HomePageState> emit) async {
    final currentState = state;

    emit(SendPArtRequestLoading());

    final result = await _sendPartRequestUseCase(SendPartRequestParams(
      partId: event.partId,
      vendorId: event.vendorId,
      sendorAccId: event.sendorAccId,
      message: event.message,
    ));

    result.fold(
      (failure) {
        emit(SendPArtRequestError(message: _mapFailureToMessage(failure)));

        if (currentState is SearchResultsLoaded) {
          emit(currentState);
        }
      },
      (response) async {
        if (!response.status) {
          emit(const SendPArtRequestError(message: "Something went wrong"));
        } else {
          emit(SendPArtRequestLoaded(sendPartRequestEntity: response));
        }

        if (currentState is SearchResultsLoaded) {
          emit(currentState);
        }
      },
    );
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

  // ===============  FOR HOME PAGE DROP DOWN

  void _onChangeStatusEvent(
      ChangeStatusEvent event, Emitter<HomePageState> emit) {
    if (state is HomePageDropdownState) {
      final currentState = state as HomePageDropdownState;
      emit(currentState.copyWith(selectedStatus: event.status));
    } else {
      emit(HomePageDropdownState(selectedStatus: event.status));
    }
  }

  void _onChangeDistanceEvent(
      ChangeDistanceEvent event, Emitter<HomePageState> emit) {
    if (state is HomePageDropdownState) {
      final currentState = state as HomePageDropdownState;
      emit(currentState.copyWith(selectedDistance: event.distance));
    } else {
      emit(HomePageDropdownState(selectedDistance: event.distance));
    }
  }

  void _onChangeSortByEvent(
      ChangeSortByEvent event, Emitter<HomePageState> emit) {
    if (state is HomePageDropdownState) {
      final currentState = state as HomePageDropdownState;
      emit(currentState.copyWith(selectedSortBy: event.sortBy));
    } else {
      emit(HomePageDropdownState(selectedSortBy: event.sortBy));
    }
  }
}
