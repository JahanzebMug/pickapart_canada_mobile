// ignore_for_file: must_be_immutable

part of 'home_page_bloc.dart';

sealed class HomePageEvent extends Equatable {
  const HomePageEvent();

  @override
  List<Object> get props => [];
}

/// =============== API
class FilterCarPartsEvent extends HomePageEvent {}

// ===============  FOR CALLING API CAR MAKE MODEL

class FetchVehiclesMakeModelEvent extends HomePageEvent {}

// ===============  FOR GETTING INVENTORY CATEGORY
class FetchInventoryCategoryEvent extends HomePageEvent {
  const FetchInventoryCategoryEvent();

  @override
  List<Object> get props => [];
}

// ===============  FOR CALLING API FETCH PARTS CATEGORY

class FetchPartsCatgoryEvent extends HomePageEvent {}

// ===============  FOR CALLING API FETCH SearchResults

class FetchSearchResultsEvent extends HomePageEvent {
  final int pageNo;
  final int pageLength;
  final String makeId;
  final String modelId;
  final String year;
  final String partId;
  final String subPartId;
  final String inventoryClass;
  final String stateName;
  final String sortBy;
  final String location;
  final String country;
  final String long;
  final String lat;
  final String disValue;

  const FetchSearchResultsEvent({
    required this.pageNo,
    required this.pageLength,
    required this.makeId,
    required this.modelId,
    required this.year,
    required this.partId,
    required this.subPartId,
    required this.inventoryClass,
    required this.stateName,
    required this.sortBy,
    required this.location,
    required this.country,
    required this.long,
    required this.lat,
    required this.disValue,
  });

  @override
  List<Object> get props => [
        pageNo,
        pageLength,
        makeId,
        modelId,
        year,
        partId,
        subPartId,
        inventoryClass,
        stateName,
        sortBy,
        location,
        country,
        long,
        lat,
        disValue,
      ];
}

// ==================   SET PART IMPRESSION API

class SetPartImpressionEvent extends HomePageEvent {
  final String doerId;
  final String partId;
  final String vendId;
  final String accId;
  final String type;
  final int value;

  const SetPartImpressionEvent(
      this.doerId, this.partId, this.vendId, this.accId, this.type, this.value);

  @override
  List<Object> get props => [doerId, partId, vendId, accId, type, value];
}

/// Send Part Reques
/// ======= SEND PART REQUEST

class SendPartRequestEvent extends HomePageEvent {
  final String partId;
  final String vendorId;
  final String sendorAccId;
  final String message;

  const SendPartRequestEvent(
    this.partId,
    this.vendorId,
    this.sendorAccId,
    this.message,
  );

  @override
  List<Object> get props => [
        partId,
        vendorId,
        sendorAccId,
        message,
      ];
}

// ========== EVENTS FOR DROP DOWNS

class ChangeStatusEvent extends HomePageEvent {
  final String status;

  const ChangeStatusEvent(this.status);
}

class ChangeDistanceEvent extends HomePageEvent {
  final String distance;

  const ChangeDistanceEvent(this.distance);
}

class ChangeSortByEvent extends HomePageEvent {
  final String sortBy;

  const ChangeSortByEvent(this.sortBy);
}

class ScanVinNumberEvent extends HomePageEvent {
  final String vinNumber;
  const ScanVinNumberEvent({required this.vinNumber});

  @override
  List<Object> get props => [];
}
