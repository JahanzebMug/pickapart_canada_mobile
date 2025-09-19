// ignore_for_file: public_member_api_docs, sort_constructors_first, prefer_const_constructors_in_immutables
// ignore_for_file: must_be_immutable

part of '../part_listing_bloc/part_listing_bloc.dart';

/// Base event class.
abstract class PartListingEvent extends Equatable {
  const PartListingEvent();
  @override
  List<Object?> get props => [];
}

// ===============  FOR CALLING API CAR MAKE MODEL

class FetchVehiclesMakeModelEvent extends PartListingEvent {}

// ===============  FOR GETTING INVENTORY CATEGORY
class FetchInventoryCategoryEvent extends PartListingEvent {
  String vendorID;
  FetchInventoryCategoryEvent({
    required this.vendorID,
  });

  @override
  List<Object> get props => [vendorID];
}

// ===============  FOR CALLING API FETCH PARTS CATEGORY

class FetchPartsCatgoryEvent extends PartListingEvent {}

//===================

class AddPartsEvent extends PartListingEvent {
  String vendId;
  String subVenId;
  String inveId;
  String makeId;
  String modelId;
  String catId;
  String subCatId;
  List<int> year;
  String description;
  String salePrice;
  String retailPrice;
  String quantit;
  String stockId;
  AddPartsEvent({
    required this.vendId,
    required this.subVenId,
    required this.inveId,
    required this.makeId,
    required this.modelId,
    required this.catId,
    required this.subCatId,
    required this.year,
    required this.description,
    required this.salePrice,
    required this.retailPrice,
    required this.quantit,
    required this.stockId,
  });

  @override
  List<Object> get props => [
        vendId,
        subVenId,
        inveId,
        makeId,
        modelId,
        catId,
        subCatId,
        year,
        description,
        salePrice,
        retailPrice,
        quantit,
        stockId
      ];
}

// =========== FOR UPLOADING PARTS IMAGES
class AddPartsImagesEventEvent extends PartListingEvent {
  List<PlatformFile> images;
  String partId;
  AddPartsImagesEventEvent({required this.images, required this.partId});

  @override
  List<Object> get props => [images];
}

// =========== FOR UPLOADING PARTS IMAGES
class UpdatePartsImagesEventEvent extends PartListingEvent {
  List<PlatformFile> images;
  String partId;
  String vendorId;
  String inventoryId;
  UpdatePartsImagesEventEvent(
      {required this.images,
      required this.partId,
      required this.inventoryId,
      required this.vendorId});

  @override
  List<Object> get props => [images, partId, inventoryId, vendorId];
}

// ==================== GET PARTLISTING CHANNEL ACCESS EVENT

class GetPartListingChannelAccessEvent extends PartListingEvent {
  String vendorId;
  String operation;
  String channelName;
  GetPartListingChannelAccessEvent({
    required this.vendorId,
    required this.operation,
    required this.channelName,
  });

  @override
  List<Object> get props => [vendorId, operation, channelName];
}

// ==================== GET All PARTS LISTING EVENT

class GetAllPartsListingEvent extends PartListingEvent {
  GetAllPartsListingEvent();

  @override
  List<Object> get props => [];
}

// ====== GET PARTS DATA FROM CHANNELS
class GetPartsDataFromChannelEvent extends PartListingEvent {
  String channelName;
  GetPartsDataFromChannelEvent({
    required this.channelName,
  });

  @override
  List<Object> get props => [channelName];
}

// =========== FOR UPDATING A PART
class UpdatePartEvent extends PartListingEvent {
  final String partId;
  final String vendId;
  final String subVenId;
  final String inveId;
  final String makeId;
  final String modelId;
  final String catId;
  final String subCatId;
  final List<int> year;
  final String description;
  final String salePrice;
  final String retailPrice;
  final String quantity;

  UpdatePartEvent(
      {required this.partId,
      required this.vendId,
      required this.subVenId,
      required this.inveId,
      required this.makeId,
      required this.modelId,
      required this.catId,
      required this.subCatId,
      required this.year,
      required this.description,
      required this.salePrice,
      required this.retailPrice,
      required this.quantity});

  @override
  List<Object> get props => [
        partId,
        vendId,
        subVenId,
        inveId,
        makeId,
        modelId,
        catId,
        subCatId,
        year,
        description,
        salePrice,
        retailPrice,
      ];
}

/// ====== VENDOR LISTED PARTS (API pagination)
class FetchVendorListedPartsEvent extends PartListingEvent {
  final String vendorId;
  final bool isOverview;
  final int perPage;
  final int page;

  final String? pageUrl;

  const FetchVendorListedPartsEvent(
      {required this.vendorId,
      required this.isOverview,
      required this.perPage,
      required this.page,
      required this.pageUrl});

  @override
  List<Object?> get props => [vendorId, isOverview, perPage, page];
}

/// ====== VENDOR NOTIFICATIONS (Firestore real-time)
class WatchVendorNotificationsEvent extends PartListingEvent {
  final String vendorId;
  final int limit;
  const WatchVendorNotificationsEvent({
    required this.vendorId,
    this.limit = 50,
  });

  @override
  List<Object?> get props => [vendorId, limit];
}

/// Optional: stop listening to the stream
class StopWatchVendorNotificationsEvent extends PartListingEvent {
  const StopWatchVendorNotificationsEvent();

  @override
  List<Object?> get props => [];
}
