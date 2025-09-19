part of 'home_page_bloc.dart';

sealed class HomePageState extends Equatable {
  const HomePageState();

  @override
  List<Object?> get props => [];
}

final class HomePageInitial extends HomePageState {}

// ===============  FOR CALLING API CAR MAKE MODEL

class VehicleMakeModelLoading extends HomePageState {}

class VehicleMakeModelLoaded extends HomePageState {
  final VehicleModelEntity vehicleResponse;

  const VehicleMakeModelLoaded({required this.vehicleResponse});
}

class VehicleMakeModelError extends HomePageState {
  final String message;

  const VehicleMakeModelError({required this.message});
}

// ===============  FOR CALLING API INVENTORY CATEGORY

class InventoryCategoryLoading extends HomePageState {}

class InventoryCategoryLoaded extends HomePageState {
  final InventoryCategoryEntity inventoryCategoryRes;

  const InventoryCategoryLoaded({required this.inventoryCategoryRes});
}

class InventoryCategoryError extends HomePageState {
  final String message;

  const InventoryCategoryError({required this.message});
}

// ===============  FOR CALLING API PARTS CATEGORY

class PartCategoryLoading extends HomePageState {}

class PartCategoryLoaded extends HomePageState {
  final VehiclePartsEntity partsCategory;

  const PartCategoryLoaded({required this.partsCategory});
}

class PartCategoryError extends HomePageState {
  final String message;

  const PartCategoryError({required this.message});
}

// ===============  FOR CALLING API SEARCH RESUTS

class SearchResultsLoading extends HomePageState {}

class SearchResultsLoaded extends HomePageState {
  final SearchResultEntity searchResult;

  const SearchResultsLoaded({required this.searchResult});
}

class SearchResultsError extends HomePageState {
  final String message;

  const SearchResultsError({required this.message});
}

// ========= for drop downs  and other filters

final class HomePageDropdownState extends HomePageState {
  final String selectedDistance;
  final String selectedStatus;
  final String selectedSortBy;

  const HomePageDropdownState({
    this.selectedDistance = 'By Distance',
    this.selectedStatus = 'Status',
    this.selectedSortBy = 'Sort By',
  });

  @override
  List<Object> get props => [
        selectedDistance,
        selectedStatus,
        selectedSortBy,
      ];

  HomePageDropdownState copyWith({
    String? selectedDistance,
    String? selectedStatus,
    String? selectedSortBy,
  }) {
    return HomePageDropdownState(
      selectedDistance: selectedDistance ?? this.selectedDistance,
      selectedStatus: selectedStatus ?? this.selectedStatus,
      selectedSortBy: selectedSortBy ?? this.selectedSortBy,
    );
  }
}

//  ============= SET PART IMPRESSION API

class SetPartsImpressionLoading extends HomePageState {}

class SetPartsImpressionLoaded extends HomePageState {
  final SetPartImpressionEntity setPartImpressionEntity;

  const SetPartsImpressionLoaded({required this.setPartImpressionEntity});
}

class SetPartsImpressionError extends HomePageState {
  final String message;

  const SetPartsImpressionError({required this.message});
}

// ================================

class ScanVinNumberLoading extends HomePageState {}

class ScanVinNumberLoaded extends HomePageState {
  final VinScanEntity vinScanEntity;

  const ScanVinNumberLoaded({required this.vinScanEntity});
}

class ScanVinNumberError extends HomePageState {
  final String message;

  const ScanVinNumberError({required this.message});
}

// ================================  SEND PART REQUEST

class SendPArtRequestLoading extends HomePageState {}

class SendPArtRequestLoaded extends HomePageState {
  final SendPartRequestEntity sendPartRequestEntity;

  const SendPArtRequestLoaded({required this.sendPartRequestEntity});
}

class SendPArtRequestError extends HomePageState {
  final String message;

  const SendPArtRequestError({required this.message});
}
