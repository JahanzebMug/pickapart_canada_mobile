import 'package:equatable/equatable.dart';

// ------------------- ENTITIES -------------------
class GetProfileByIdEntity extends Equatable {
  final bool status;
  final String message;
  final List<VendorProfileEntity> data;

  const GetProfileByIdEntity({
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
  final String? location;
  final String? long;
  final String? lat;
  final String? country;
  final String? officialEmail;
  final String? officialPhone;
  final String? ownerIdNumber;
  final String? ownerIdFullName;
  final String? tradeLicenseNumber;
  final String? profileDocStateArrayId;
  final String? statePosition;
  final String? stateId;
  final int? isOwner;
  final int? iAdmitNotOwner;
  final String? profileStateLabel;
  final String? filesIdArray;
  final int? main;
  final dynamic totalListing;
  final dynamic totalListingRequested;
  final dynamic totalListingConver;
  final dynamic listingPerformance;
  final dynamic totalImperssions;
  final dynamic totalClikcs;
  final dynamic totalBranches;
  final String? createdAt;
  final String? updatedAt;
  final List<VendorStateEntity> vendorState;
  final List<AccountStateEntity> accountState;
  final List<VendorFileEntity> files;

  const VendorProfileEntity({
    required this.id,
    required this.accId,
    required this.vendId,
    this.address,
    this.businessName,
    this.location,
    this.long,
    this.lat,
    this.country,
    this.officialEmail,
    this.officialPhone,
    this.ownerIdNumber,
    this.ownerIdFullName,
    this.tradeLicenseNumber,
    this.profileDocStateArrayId,
    this.statePosition,
    this.stateId,
    this.isOwner,
    this.iAdmitNotOwner,
    this.profileStateLabel,
    this.filesIdArray,
    this.main,
    this.totalListing,
    this.totalListingRequested,
    this.totalListingConver,
    this.listingPerformance,
    this.totalImperssions,
    this.totalClikcs,
    this.totalBranches,
    this.createdAt,
    this.updatedAt,
    required this.vendorState,
    required this.accountState,
    required this.files,
  });

  @override
  @override
  List<Object?> get props => [
        id,
        accId,
        vendId,
        address,
        businessName,
        location,
        long,
        lat,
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
        totalListingConver,
        listingPerformance,
        totalImperssions,
        totalClikcs,
        totalBranches,
        createdAt,
        updatedAt,
        vendorState,
        accountState,
        files,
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
  final String? timePeriod;
  final String createdAt;
  final String updatedAt;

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
  final String stateCode;
  final String stateName;
  final String? timePeriod;
  final String createdAt;
  final String updatedAt;

  const AccountStateEntity({
    required this.id,
    required this.stateId,
    required this.accId,
    required this.doerAccId,
    required this.note,
    required this.reason,
    required this.stateCode,
    required this.stateName,
    this.timePeriod,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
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

class VendorFileEntity extends Equatable {
  final int id;
  final String accMediaId;
  final String accId;
  final String? vendId;
  final String fileName;
  final String filePath;
  final int fileSize;
  final String mediaType;
  final String uploadDate;
  final String? expiryDate;
  final String createdAt;
  final String updatedAt;
  final List<VendorFileStateEntity> state;

  const VendorFileEntity({
    required this.id,
    required this.accMediaId,
    required this.accId,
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
        vendId,
        fileName,
        filePath,
        fileSize,
        mediaType,
        uploadDate,
        expiryDate,
        createdAt,
        updatedAt,
      ];
}

class VendorFileStateEntity extends Equatable {
  final int id;
  final String accMediaId;
  final String accId;
  final String? stateId;
  final String? doerId;
  final String? stateName;
  final String? note;
  final String? reason;
  final String? stateCode;
  final String createdAt;
  final String updatedAt;

  const VendorFileStateEntity({
    required this.id,
    required this.accMediaId,
    required this.accId,
    this.stateId,
    this.doerId,
    this.stateName,
    this.note,
    this.reason,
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
        stateName,
        note,
        reason,
        stateCode,
        createdAt,
        updatedAt,
      ];
}
