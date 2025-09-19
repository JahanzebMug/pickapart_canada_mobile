// vendor_profile_text_data_entity.dart

import 'package:equatable/equatable.dart';

class VendorProfileTextDataEntity extends Equatable {
  final bool? status;
  final String? message;
  final VendorProfileData? data;

  const VendorProfileTextDataEntity({
    this.status,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props => [status, message, data];
}

class VendorProfileData extends Equatable {
  final String? vendId;
  final ProfileState? profileState;

  const VendorProfileData({
    this.vendId,
    this.profileState,
  });

  @override
  List<Object?> get props => [vendId, profileState];
}

class ProfileState extends Equatable {
  final String? stateId;
  final String? doerAccId;
  final String? note;
  final String? reason;
  final String? stateCode;
  final String? stateName;

  const ProfileState({
    this.stateId,
    this.doerAccId,
    this.note,
    this.reason,
    this.stateCode,
    this.stateName,
  });

  @override
  List<Object?> get props =>
      [stateId, doerAccId, note, reason, stateCode, stateName];
}
