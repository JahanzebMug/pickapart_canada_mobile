// vendor_profile_text_data_model.dart

import 'package:picksapart/features/common/user-profile/domain/entities/vendor/vendor_profile_text_data_entity.dart';

class VendorProfileTextDataModel extends VendorProfileTextDataEntity {
  const VendorProfileTextDataModel({
    bool? status,
    String? message,
    VendorProfileDataModel? data,
  }) : super(
          status: status,
          message: message,
          data: data,
        );

  factory VendorProfileTextDataModel.fromJson(Map<String, dynamic> json) {
    return VendorProfileTextDataModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? VendorProfileDataModel.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': (data as VendorProfileDataModel?)?.toJson(),
    };
  }
}

class VendorProfileDataModel extends VendorProfileData {
  const VendorProfileDataModel({
    String? vendId,
    ProfileStateModel? profileState,
  }) : super(
          vendId: vendId,
          profileState: profileState,
        );

  factory VendorProfileDataModel.fromJson(Map<String, dynamic> json) {
    return VendorProfileDataModel(
      vendId: json['vend_id'] as String?,
      profileState: json['profile_state'] != null
          ? ProfileStateModel.fromJson(json['profile_state'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'vend_id': vendId,
      'profile_state': (profileState as ProfileStateModel?)?.toJson(),
    };
  }
}

class ProfileStateModel extends ProfileState {
  const ProfileStateModel({
    String? stateId,
    String? doerAccId,
    String? note,
    String? reason,
    String? stateCode,
    String? stateName,
  }) : super(
          stateId: stateId,
          doerAccId: doerAccId,
          note: note,
          reason: reason,
          stateCode: stateCode,
          stateName: stateName,
        );

  factory ProfileStateModel.fromJson(Map<String, dynamic> json) {
    return ProfileStateModel(
      stateId: json['state_id'] as String?,
      doerAccId: json['doer_acc_id'] as String?,
      note: json['note'] as String?,
      reason: json['reason'] as String?,
      stateCode: json['state_code'] as String?,
      stateName: json['state_name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'state_id': stateId,
      'doer_acc_id': doerAccId,
      'note': note,
      'reason': reason,
      'state_code': stateCode,
      'state_name': stateName,
    };
  }
}
