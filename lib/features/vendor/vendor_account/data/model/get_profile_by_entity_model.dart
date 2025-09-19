import 'package:picksapart/features/vendor/vendor_account/domain/entities/get_profile_by_id_entity.dart';

class GetProfileByIdModel extends GetProfileByIdEntity {
  const GetProfileByIdModel({
    required bool status,
    required String message,
    required List<VendorProfileModel> data,
  }) : super(status: status, message: message, data: data);

  factory GetProfileByIdModel.fromJson(Map<String, dynamic> json) {
    return GetProfileByIdModel(
      status: json['status'],
      message: json['message'],
      data: List<VendorProfileModel>.from(
        json['data'].map((x) => VendorProfileModel.fromJson(x)),
      ),
    );
  }
}

class VendorProfileModel extends VendorProfileEntity {
  const VendorProfileModel({
    required int id,
    required String accId,
    required String vendId,
    String? address,
    String? businessName,
    String? location,
    String? long,
    String? lat,
    String? country,
    String? officialEmail,
    String? officialPhone,
    String? ownerIdNumber,
    String? ownerIdFullName,
    String? tradeLicenseNumber,
    String? profileDocStateArrayId,
    String? statePosition,
    String? stateId,
    int? isOwner,
    int? iAdmitNotOwner,
    String? profileStateLabel,
    String? filesIdArray,
    int? main,
    dynamic totalListing,
    dynamic totalListingRequested,
    dynamic totalListingConver,
    dynamic listingPerformance,
    dynamic totalImperssions,
    dynamic totalClikcs,
    dynamic totalBranches,
    String? createdAt,
    String? updatedAt,
    required List<VendorStateModel> vendorState,
    required List<AccountStateModel> accountState,
    required List<VendorFileModel> files,
  }) : super(
          id: id,
          accId: accId,
          vendId: vendId,
          address: address,
          businessName: businessName,
          location: location,
          long: long,
          lat: lat,
          country: country,
          officialEmail: officialEmail,
          officialPhone: officialPhone,
          ownerIdNumber: ownerIdNumber,
          ownerIdFullName: ownerIdFullName,
          tradeLicenseNumber: tradeLicenseNumber,
          profileDocStateArrayId: profileDocStateArrayId,
          statePosition: statePosition,
          stateId: stateId,
          isOwner: isOwner,
          iAdmitNotOwner: iAdmitNotOwner,
          profileStateLabel: profileStateLabel,
          filesIdArray: filesIdArray,
          main: main,
          totalListing: totalListing,
          totalListingRequested: totalListingRequested,
          totalListingConver: totalListingConver,
          listingPerformance: listingPerformance,
          totalImperssions: totalImperssions,
          totalClikcs: totalClikcs,
          totalBranches: totalBranches,
          createdAt: createdAt,
          updatedAt: updatedAt,
          vendorState: vendorState,
          accountState: accountState,
          files: files,
        );

  factory VendorProfileModel.fromJson(Map<String, dynamic> json) {
    return VendorProfileModel(
      id: json['id'],
      accId: json['acc_id'],
      vendId: json['vend_id'],
      address: json['address'],
      businessName: json['business_name'],
      location: json['location'],
      long: json['long'],
      lat: json['lat'],
      country: json['country'],
      officialEmail: json['official_email'],
      officialPhone: json['official_phone'],
      ownerIdNumber: json['owner_id_number'],
      ownerIdFullName: json['owner_id_full_name'],
      tradeLicenseNumber: json['trade_license_number'],
      profileDocStateArrayId: json['profile_doc_state_array_id'],
      statePosition: json['state_position'],
      stateId: json['state_id'],
      isOwner: json['isOwner'],
      iAdmitNotOwner: json['i_admit_not_owner'],
      profileStateLabel: json['profile_state_lable'],
      filesIdArray: json['files_id_array'],
      main: json['main'],
      totalListing: json['totalListing'],
      totalListingRequested: json['TotalListingRequested'],
      totalListingConver: json['total_listing_conver'],
      listingPerformance: json['listing_performance'],
      totalImperssions: json['total_imperssions'],
      totalClikcs: json['total_clikcs'],
      totalBranches: json['total_branches'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      vendorState: List<VendorStateModel>.from(
        json['vendor_state'].map((x) => VendorStateModel.fromJson(x)),
      ),
      accountState: List<AccountStateModel>.from(
        json['account_state'].map((x) => AccountStateModel.fromJson(x)),
      ),
      files: List<VendorFileModel>.from(
        json['files'].map((x) => VendorFileModel.fromJson(x)),
      ),
    );
  }
}

class VendorStateModel extends VendorStateEntity {
  const VendorStateModel({
    required int id,
    required String stateId,
    required String accId,
    required String doerAccId,
    required String vendId,
    required String note,
    required String reason,
    required String stateCode,
    required String stateName,
    String? timePeriod,
    required String createdAt,
    required String updatedAt,
  }) : super(
          id: id,
          stateId: stateId,
          accId: accId,
          doerAccId: doerAccId,
          vendId: vendId,
          note: note,
          reason: reason,
          stateCode: stateCode,
          stateName: stateName,
          timePeriod: timePeriod,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory VendorStateModel.fromJson(Map<String, dynamic> json) {
    return VendorStateModel(
      id: json['id'] ?? 0,
      stateId: json['state_id'] ?? '',
      accId: json['acc_id'] ?? '',
      doerAccId: json['doer_acc_id'] ?? '',
      vendId: json['vend_id'] ?? '',
      note: json['note'] ?? '',
      reason: json['reason'] ?? '',
      stateCode: json['state_code'] ?? '',
      stateName: json['state_name'] ?? '',
      timePeriod: json['time_period'] ?? '',
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class AccountStateModel extends AccountStateEntity {
  const AccountStateModel({
    required int id,
    required String stateId,
    required String accId,
    required String doerAccId,
    required String note,
    required String reason,
    required String stateCode,
    required String stateName,
    String? timePeriod,
    required String createdAt,
    required String updatedAt,
  }) : super(
          id: id,
          stateId: stateId,
          accId: accId,
          doerAccId: doerAccId,
          note: note,
          reason: reason,
          stateCode: stateCode,
          stateName: stateName,
          timePeriod: timePeriod,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory AccountStateModel.fromJson(Map<String, dynamic> json) {
    return AccountStateModel(
      id: json['id'],
      stateId: json['state_id'],
      accId: json['acc_id'],
      doerAccId: json['doer_acc_id'],
      note: json['note'],
      reason: json['reason'],
      stateCode: json['state_code'],
      stateName: json['state_name'],
      timePeriod: json['time_period'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class VendorFileModel extends VendorFileEntity {
  const VendorFileModel({
    required int id,
    required String accMediaId,
    required String accId,
    String? vendId,
    required String fileName,
    required String filePath,
    required int fileSize,
    required String mediaType,
    required String uploadDate,
    String? expiryDate,
    required String createdAt,
    required String updatedAt,
    required List<VendorFileStateModel> state,
  }) : super(
          id: id,
          accMediaId: accMediaId,
          accId: accId,
          vendId: vendId,
          fileName: fileName,
          filePath: filePath,
          fileSize: fileSize,
          mediaType: mediaType,
          uploadDate: uploadDate,
          expiryDate: expiryDate,
          createdAt: createdAt,
          updatedAt: updatedAt,
          state: state,
        );

  factory VendorFileModel.fromJson(Map<String, dynamic> json) {
    return VendorFileModel(
      id: json['id'],
      accMediaId: json['acc_media_id'],
      accId: json['acc_id'],
      vendId: json['vend_id'],
      fileName: json['file_name'],
      filePath: json['file_path'],
      fileSize: json['file_size'],
      mediaType: json['media_type'],
      uploadDate: json['upload_date'],
      expiryDate: json['expiry_date'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      state: List<VendorFileStateModel>.from(
        json['state'].map((x) => VendorFileStateModel.fromJson(x)),
      ),
    );
  }
}

class VendorFileStateModel extends VendorFileStateEntity {
  const VendorFileStateModel({
    required int id,
    required String accMediaId,
    required String accId,
    String? stateId,
    String? doerId,
    String? stateName,
    String? note,
    String? reason,
    String? stateCode,
    required String createdAt,
    required String updatedAt,
  }) : super(
          id: id,
          accMediaId: accMediaId,
          accId: accId,
          stateId: stateId,
          doerId: doerId,
          stateName: stateName,
          note: note,
          reason: reason,
          stateCode: stateCode,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory VendorFileStateModel.fromJson(Map<String, dynamic> json) {
    return VendorFileStateModel(
      id: json['id'],
      accMediaId: json['acc_media_id'],
      accId: json['acc_id'],
      stateId: json['state_id'],
      doerId: json['doer_id'],
      stateName: json['state_name'],
      note: json['note'],
      reason: json['reason'],
      stateCode: json['state_code'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
