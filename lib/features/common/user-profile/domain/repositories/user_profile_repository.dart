import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_profile_text_data_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_profiles_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_upload_profile_file_data_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/vendor/vendor_profile_file_data_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/vendor/vendor_profile_text_data_entity.dart';

abstract interface class UserProfileRepository {
  Future<Either<Failure, VendorProfileTextDataEntity>>
      uploadVendorProfileTextData(
          {String firstName,
          String lastName,
          String location,
          String accountType,
          String businessName,
          String lattitude,
          String longitude,
          String community,
          String officialEmail,
          String officialPhone,
          String ownerIdNumber,
          String ownerIdFullName,
          String statePosition,
          bool isOwner,
          bool admitNotOwner,
          String accountOwnerPhone,
          String accountID,
          String address,
          String? callType});

  Future<Either<Failure, VendorProfileFileDataEntity>>
      uploadVendorProfileFileData({
    required Map<String, String> protocolJson,
    required Map<String, String> fileExpiryJson,
    required Uint8List accountZipBytes,
    required Uint8List profileZipBytes,
  });

  ///   ============ GARAGE
  Future<Either<Failure, GarageProfileEntity>> addGarageProfileTextData({
    required String accId,
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String garageEmail,
    required String businessPhone,
    required String garageName,
    required String accountType,
    required String location,
    required String long,
    required String lat,
    required String garageLocation,
    required String country,
    required String address,
    required String callType,
    required int iAgreeToTerms,
  });

  Future<Either<Failure, GarageProfileUploadFileDataEntity>>
      uploadGarageProfileFileData({
    required Map<String, String> protocolJson,
    required Map<String, String> fileExpiryJson,
    required Uint8List accountZipBytes,
    required Uint8List profileZipBytes,
  });

  Future<Either<Failure, GarageProfileUploadFileDataEntity>>
      normalUserProfileImage({
    required Map<String, String> protocolJson,
    required Map<String, String> fileExpiryJson,
    required Uint8List accountZipBytes,
  });

  Future<Either<Failure, GarageProfilesEntity>> garageProfiles({
    required String accountIg,
    String? garageId,
  });

  /// ============ NORMAL USER
  Future<Either<Failure, bool>> updateNormalUserProfile({
    required String accId,
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
  });
}
