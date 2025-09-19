// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/user-profile/domain/repositories/user_profile_repository.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/vendor/vendor_profile_text_data_entity.dart';

class UserProfileTextDataUseCase
    implements
        UseCase<VendorProfileTextDataEntity, VendorProfileTextDataParams> {
  UserProfileRepository userProfileRepository;

  UserProfileTextDataUseCase({required this.userProfileRepository});

  @override
  Future<Either<Failure, VendorProfileTextDataEntity>> call(params) {
    return userProfileRepository.uploadVendorProfileTextData(
        firstName: params.firstName ?? "",
        lastName: params.lastName ?? "",
        location: params.location ?? "",
        lattitude: params.lattitude ?? "",
        businessName: params.bussinessName ?? "",
        longitude: params.longitude ?? "",
        accountType: params.accountType ?? "",
        community: params.community ?? "",
        officialEmail: params.officialEmail ?? "",
        officialPhone: params.officialPhone ?? "",
        ownerIdNumber: params.ownerIdNumber ?? "",
        ownerIdFullName: params.ownerIdFullName ?? "",
        statePosition: params.statePosition ?? "",
        isOwner: params.isOwner ?? false,
        admitNotOwner: params.admitNotOwner ?? false,
        accountOwnerPhone: params.accountOwnerPhone ?? "",
        accountID: params.accountID ?? "",
        callType: params.callType,
        address: params.address ?? "");
  }
}

class VendorProfileTextDataParams {
  String? firstName;
  String? lastName;
  String? location;
  String? community;
  String? bussinessName;
  String? officialEmail;
  String? officialPhone;
  String? ownerIdNumber;
  String? ownerIdFullName;
  String? statePosition;
  String? lattitude;
  String? longitude;
  String? accountType;
  bool? isOwner;
  bool? admitNotOwner;
  String? callType;
  String? address;

  String? accountOwnerPhone;
  String? accountID;
  VendorProfileTextDataParams(
      {this.firstName,
      this.lastName,
      this.accountType,
      this.bussinessName,
      this.location,
      this.lattitude,
      this.longitude,
      this.community,
      this.officialEmail,
      this.officialPhone,
      this.ownerIdNumber,
      this.ownerIdFullName,
      this.statePosition,
      this.isOwner,
      this.admitNotOwner,
      this.accountOwnerPhone,
      this.accountID,
      this.address,
      this.callType});
}
