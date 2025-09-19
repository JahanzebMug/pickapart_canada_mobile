import 'package:equatable/equatable.dart';

class VendorProfileResponseEntity extends Equatable {
  final bool status;
  final String message;
  final List<VendorProfileEntity> data;

  const VendorProfileResponseEntity({
    required this.status,
    required this.message,
    required this.data,
  });

  @override
  List<Object?> get props => [status, message, data];
}

class VendorProfileEntity extends Equatable {
  final int id;
  final String accId;
  final String vendId;
  final String? address;
  final String? businessName;
  final String location;
  final String longitude;
  final String latitude;
  final String country;
  final String officialEmail;
  final String officialPhone;
  final String? ownerIdNumber;
  final String? ownerIdFullName;
  final String? tradeLicenseNumber;
  final String? profileDocStateArrayId;
  final String? statePosition;
  final String? stateId;
  final int isOwner;
  final int iAdmitNotOwner;
  final String? profileStateLabel;
  final String? filesIdArray;
  final int main;
  final int? totalListing;
  final int? totalListingRequested;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<VendorProfileFileEntity> files;
  final List<VendorStateEntity> vendorState;
  final List<AccountStateEntity> accountState;

  const VendorProfileEntity({
    required this.id,
    required this.accId,
    required this.vendId,
    this.address,
    this.businessName,
    required this.location,
    required this.longitude,
    required this.latitude,
    required this.country,
    required this.officialEmail,
    required this.officialPhone,
    this.ownerIdNumber,
    this.ownerIdFullName,
    this.tradeLicenseNumber,
    this.profileDocStateArrayId,
    this.statePosition,
    this.stateId,
    required this.isOwner,
    required this.iAdmitNotOwner,
    this.profileStateLabel,
    this.filesIdArray,
    required this.main,
    this.totalListing,
    this.totalListingRequested,
    required this.createdAt,
    required this.updatedAt,
    required this.files,
    required this.vendorState,
    required this.accountState,
  });

  @override
  List<Object?> get props => [
        id,
        accId,
        vendId,
        address,
        businessName,
        location,
        longitude,
        latitude,
        country,
        officialEmail,
        officialPhone,
        ownerIdNumber,
        ownerIdFullName,
        tradeLicenseNumber,
        profileDocStateArrayId,
        statePosition,
        stateId,
        isOwner,
        iAdmitNotOwner,
        profileStateLabel,
        filesIdArray,
        main,
        totalListing,
        totalListingRequested,
        createdAt,
        updatedAt,
        files,
        vendorState,
        accountState,
      ];
}

class VendorProfileFileEntity extends Equatable {
  final int id;
  final String accMediaId;
  final String accId;
  final String? graId;
  final String? subVenId;
  final String? vendId;
  final String fileName;
  final String filePath;
  final int fileSize;
  final String mediaType;
  final DateTime uploadDate;
  final DateTime? expiryDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<VendorFileStateEntity> state;

  const VendorProfileFileEntity({
    required this.id,
    required this.accMediaId,
    required this.accId,
    this.graId,
    this.subVenId,
    this.vendId,
    required this.fileName,
    required this.filePath,
    required this.fileSize,
    required this.mediaType,
    required this.uploadDate,
    this.expiryDate,
    required this.createdAt,
    required this.updatedAt,
    required this.state,
  });

  @override
  List<Object?> get props => [
        id,
        accMediaId,
        accId,
        graId,
        subVenId,
        vendId,
        fileName,
        filePath,
        fileSize,
        mediaType,
        uploadDate,
        expiryDate,
        createdAt,
        updatedAt,
        state,
      ];
}

class VendorFileStateEntity extends Equatable {
  final int id;
  final String accMediaId;
  final String accId;
  final String stateId;
  final String doerId;
  final String? linkedToId;
  final String stateName;
  final String note;
  final String reason;
  final String? stateCode;
  final DateTime createdAt;
  final DateTime updatedAt;

  const VendorFileStateEntity({
    required this.id,
    required this.accMediaId,
    required this.accId,
    required this.stateId,
    required this.doerId,
    this.linkedToId,
    required this.stateName,
    required this.note,
    required this.reason,
    this.stateCode,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        accMediaId,
        accId,
        stateId,
        doerId,
        linkedToId,
        stateName,
        note,
        reason,
        stateCode,
        createdAt,
        updatedAt,
      ];
}

class VendorStateEntity extends Equatable {
  final int id;
  final String stateId;
  final String accId;
  final String doerAccId;
  final String vendId;
  final String note;
  final String reason;
  final String stateCode;
  final String stateName;
  final DateTime? timePeriod;
  final DateTime createdAt;
  final DateTime updatedAt;

  const VendorStateEntity({
    required this.id,
    required this.stateId,
    required this.accId,
    required this.doerAccId,
    required this.vendId,
    required this.note,
    required this.reason,
    required this.stateCode,
    required this.stateName,
    this.timePeriod,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        stateId,
        accId,
        doerAccId,
        vendId,
        note,
        reason,
        stateCode,
        stateName,
        timePeriod,
        createdAt,
        updatedAt,
      ];
}

class AccountStateEntity extends Equatable {
  final int id;
  final String stateId;
  final String accId;
  final String doerAccId;
  final String note;
  final String reason;
  final String? stateCode;
  final String stateName;
  final DateTime? timePeriod;
  final DateTime createdAt;
  final DateTime updatedAt;

  const AccountStateEntity({
    required this.id,
    required this.stateId,
    required this.accId,
    required this.doerAccId,
    required this.note,
    required this.reason,
    this.stateCode,
    required this.stateName,
    this.timePeriod,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        stateId,
        accId,
        doerAccId,
        note,
        reason,
        stateCode,
        stateName,
        timePeriod,
        createdAt,
        updatedAt,
      ];
}
