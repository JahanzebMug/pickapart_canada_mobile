part of '../part_listing_bloc/part_listing_bloc.dart';

abstract class PartListingState extends Equatable {
  const PartListingState();
  @override
  List<Object?> get props => [];
}

class VendorDashboardInitialState extends PartListingState {
  const VendorDashboardInitialState();
  @override
  List<Object?> get props => [];
}

// ===============  FOR CALLING API CAR MAKE MODEL

class VehicleMakeModelLoading extends PartListingState {}

class VehicleMakeModelLoaded extends PartListingState {
  final VehicleModelEntity vehicleResponse;

  const VehicleMakeModelLoaded({required this.vehicleResponse});
}

class VehicleMakeModelError extends PartListingState {
  final String message;

  const VehicleMakeModelError({required this.message});
}

// ===============  FOR CALLING API INVENTORY CATEGORY

class InventoryCategoryLoading extends PartListingState {}

class InventoryCategoryLoaded extends PartListingState {
  final InventoryCategoryEntity inventoryCategoryRes;

  const InventoryCategoryLoaded({required this.inventoryCategoryRes});
}

class InventoryCategoryError extends PartListingState {
  final String message;

  const InventoryCategoryError({required this.message});
}

// ===============  FOR CALLING API PARTS CATEGORY

class PartCategoryLoading extends PartListingState {}

class PartCategoryLoaded extends PartListingState {
  final VehiclePartsEntity partsCategory;

  const PartCategoryLoaded({required this.partsCategory});
}

class PartCategoryError extends PartListingState {
  final String message;

  const PartCategoryError({required this.message});
}

// ===============  FOR CALLING API ADD PARTS

class AddPartsLoading extends PartListingState {}

class AddPartsLoaded extends PartListingState {
  final AddPartEntity addPartEntity;

  const AddPartsLoaded({required this.addPartEntity});
}

class AddPartsError extends PartListingState {
  final String message;

  const AddPartsError({required this.message});
}

// ===============  FOR CALLING API ADD PARTS   IMAGES

class AddPartsImagesLoading extends PartListingState {}

class AddPartsImagesLoaded extends PartListingState {
  final AddPartImagesEntity addPartImagesEntity;

  const AddPartsImagesLoaded({required this.addPartImagesEntity});
}

class AddPartsImagesError extends PartListingState {
  final String message;

  const AddPartsImagesError({required this.message});
}

// ===============  GET PART LISTING CHANNEL ACCESS

class GetPArtListingChannelAccessLoading extends PartListingState {}

class GetPArtListingChannelAccessLoaded extends PartListingState {
  final GetPartListChannelAccessEntity getPartListChannelAccessEntity;

  const GetPArtListingChannelAccessLoaded(
      {required this.getPartListChannelAccessEntity});
}

class GetPArtListingChannelAccessError extends PartListingState {
  final String message;

  const GetPArtListingChannelAccessError({required this.message});
}

///  GET APP PARTS FROM API

class GetAllPartsLoading extends PartListingState {}

class GetAllPartsLoaded extends PartListingState {
  final AllPartsEntity getAppPartsEntity;

  const GetAllPartsLoaded({required this.getAppPartsEntity});
}

class GetAllPartsError extends PartListingState {
  final String message;

  const GetAllPartsError({required this.message});
}

// ====== GET PARTS DATA FROM CHANNELS

class GetPartsDataFromChannelLoading extends PartListingState {}

class GetPartsDataFromChannelLoaded extends PartListingState {
  final AllPartsEntity getPartsDataFromChannelEntity;

  const GetPartsDataFromChannelLoaded(
      {required this.getPartsDataFromChannelEntity});
}

class GetPartsDataFromChannelError extends PartListingState {
  final String message;

  const GetPartsDataFromChannelError({required this.message});
}

// ===============  FOR CALLING API UPDATE PART

class UpdatePartLoading extends PartListingState {}

class UpdatePartLoaded extends PartListingState {
  final PartUpdateEntity partUpdateEntity;

  const UpdatePartLoaded({required this.partUpdateEntity});

  @override
  List<Object?> get props => [partUpdateEntity];
}

class UpdatePartError extends PartListingState {
  final String message;

  const UpdatePartError({required this.message});

  @override
  List<Object?> get props => [message];
}

// ====== VENDOR LISTED PARTS (paginated API)
class VendorListedPartsLoading extends PartListingState {
  final bool isLoadMore; // false = first page; true = subsequent pages
  const VendorListedPartsLoading({this.isLoadMore = false});

  @override
  List<Object?> get props => [isLoadMore];
}

class VendorListedPartsLoaded extends PartListingState {
  final VnedorAllPartsEntity data;
  final bool
      canLoadMore; // computed from pagination meta (currentPage < lastPage)

  const VendorListedPartsLoaded({
    required this.data,
    required this.canLoadMore,
  });

  @override
  List<Object?> get props => [data, canLoadMore];
}

class VendorListedPartsError extends PartListingState {
  final String message;
  final bool
      isLoadMore; // show inline error at bottom if it was a load-more failure

  const VendorListedPartsError(this.message, {this.isLoadMore = false});

  @override
  List<Object?> get props => [message, isLoadMore];
}

/// ====== VENDOR NOTIFICATIONS (Firestore real-time)
class VendorNotificationsLoading extends PartListingState {
  const VendorNotificationsLoading();

  @override
  List<Object?> get props => [];
}

class VendorNotificationsLoaded extends PartListingState {
  final List<VendorAppNotificationEntity> items;
  const VendorNotificationsLoaded({required this.items});

  @override
  List<Object?> get props => [items];
}

class VendorNotificationsError extends PartListingState {
  final String message;
  const VendorNotificationsError(this.message);

  @override
  List<Object?> get props => [message];
}
