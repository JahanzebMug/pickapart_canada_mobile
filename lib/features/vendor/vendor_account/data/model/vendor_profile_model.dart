

// ignore_for_file: unnecessary_null_checks
import 'package:picksapart/features/vendor/vendor_account/domain/entities/vendor_profile_entity.dart';

class VendorProfileResponseModel extends VendorProfileResponseEntity {
  const VendorProfileResponseModel({
    required bool status,
    required String message,
    required List<VendorProfileModel> data,
  }) : super(status: status, message: message, data: data);

  factory VendorProfileResponseModel.fromJson(Map<String, dynamic> json) {
    return VendorProfileResponseModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>)
          .map((e) => VendorProfileModel.fromJson(e))
          .toList(),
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
    required String location,
    required String longitude,
    required String latitude,
    required String country,
    required String officialEmail,
    required String officialPhone,
    String? ownerIdNumber,
    String? ownerIdFullName,
    String? tradeLicenseNumber,
    String? profileDocStateArrayId,
    String? statePosition,
    String? stateId,
    required int isOwner,
    required int iAdmitNotOwner,
    String? profileStateLabel,
    String? filesIdArray,
    required int main,
    int? totalListing,
    int? totalListingRequested,
    required DateTime createdAt,
    required DateTime updatedAt,
    required List<VendorProfileFileModel> files,
    required List<VendorStateModel> vendorState,
    required List<AccountStateModel> accountState,
  }) : super(
          id: id,
          accId: accId,
          vendId: vendId,
          address: address,
          businessName: businessName,
          location: location,
          longitude: longitude,
          latitude: latitude,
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
          createdAt: createdAt,
          updatedAt: updatedAt,
          files: files,
          vendorState: vendorState,
          accountState: accountState,
        );

  factory VendorProfileModel.fromJson(Map<String, dynamic> json) {
    return VendorProfileModel(
      id: json['id'],
      accId: json['acc_id'] ?? '',
      vendId: json['vend_id'] ?? '',
      address: json['address'],
      businessName: json['business_name'],
      location: json['location'] ?? '',
      longitude: json['long']?.toString() ?? '',
      latitude: json['lat']?.toString() ?? '',
      country: json['country'] ?? '',
      officialEmail: json['official_email'] ?? '',
      officialPhone: json['official_phone'] ?? '',
      ownerIdNumber: json['owner_id_number'],
      ownerIdFullName: json['owner_id_full_name'],
      tradeLicenseNumber: json['trade_license_number'],
      profileDocStateArrayId: json['profile_doc_state_array_id'],
      statePosition: json['state_position'],
      stateId: json['state_id'],
      isOwner: json['isOwner'] ?? 0,
      iAdmitNotOwner: json['i_admit_not_owner'] ?? 0,
      profileStateLabel: json['profile_state_lable'],
      filesIdArray: json['files_id_array']?.toString(),
      main: json['main'] ?? 0,
      totalListing: json['totalListing'],
      totalListingRequested: json['TotalListingRequested'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      files: (json['files'] as List<dynamic>)
          .map((e) => VendorProfileFileModel.fromJson(e))
          .toList(),
      vendorState: (json['vendor_state'] as List<dynamic>)
          .map((e) => VendorStateModel.fromJson(e))
          .toList(),
      accountState: (json['account_state'] as List<dynamic>)
          .map((e) => AccountStateModel.fromJson(e))
          .toList(),
    );
  }
}

class VendorProfileFileModel extends VendorProfileFileEntity {
  const VendorProfileFileModel({
    required int id,
    required String accMediaId,
    required String accId,
    String? graId,
    String? subVenId,
    String? vendId,
    required String fileName,
    required String filePath,
    required int fileSize,
    required String mediaType,
    required DateTime uploadDate,
    DateTime? expiryDate,
    required DateTime createdAt,
    required DateTime updatedAt,
    required List<VendorFileStateModel> state,
  }) : super(
          id: id,
          accMediaId: accMediaId,
          accId: accId,
          graId: graId,
          subVenId: subVenId,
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

  factory VendorProfileFileModel.fromJson(Map<String, dynamic> json) {
    return VendorProfileFileModel(
      id: json['id'],
      accMediaId: json['acc_media_id'] ?? '',
      accId: json['acc_id'] ?? '',
      graId: json['gra_id'],
      subVenId: json['sub_ven_id'],
      vendId: json['vend_id'],
      fileName: json['file_name'] ?? '',
      filePath: json['file_path'] ?? '',
      fileSize: json['file_size'] ?? 0,
      mediaType: json['media_type'] ?? '',
      uploadDate: DateTime.parse(json['upload_date']),
      expiryDate: json['expiry_date'] != null
          ? DateTime.tryParse(json['expiry_date'])
          : null,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      state: (json['state'] as List<dynamic>)
          .map((e) => VendorFileStateModel.fromJson(e))
          .toList(),
    );
  }
}

class VendorFileStateModel extends VendorFileStateEntity {
  const VendorFileStateModel({
    required int id,
    required String accMediaId,
    required String accId,
    required String stateId,
    required String doerId,
    String? linkedToId,
    required String stateName,
    required String note,
    required String reason,
    String? stateCode,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super(
          id: id,
          accMediaId: accMediaId,
          accId: accId,
          stateId: stateId,
          doerId: doerId,
          linkedToId: linkedToId,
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
      linkedToId: json['linked_to_id'],
      stateName: json['state_name'],
      note: json['note'],
      reason: json['reason'],
      stateCode: json['state_code'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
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
    DateTime? timePeriod,
    required DateTime createdAt,
    required DateTime updatedAt,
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
      id: json['id'],
      stateId: json['state_id'],
      accId: json['acc_id'],
      doerAccId: json['doer_acc_id'],
      vendId: json['vend_id'],
      note: json['note'],
      reason: json['reason'],
      stateCode: json['state_code'],
      stateName: json['state_name'],
      timePeriod: json['time_period'] != null
          ? DateTime.tryParse(json['time_period'])
          : null,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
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
    String? stateCode,
    required String stateName,
    DateTime? timePeriod,
    required DateTime createdAt,
    required DateTime updatedAt,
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
      timePeriod: json['time_period'] != null
          ? DateTime.tryParse(json['time_period'])
          : null,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}
