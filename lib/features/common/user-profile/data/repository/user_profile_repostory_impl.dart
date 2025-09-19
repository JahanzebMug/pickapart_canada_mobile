// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/common/user-profile/data/datasource/remote_data_source/user_profile_remote_data_source.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_profile_text_data_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_profiles_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_upload_profile_file_data_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/vendor/vendor_profile_file_data_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/vendor/vendor_profile_text_data_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/repositories/user_profile_repository.dart';

class UserProfileRepositoryImple implements UserProfileRepository {
  final UserProfileRemoteDataSource profileRemoteDataSource;
  UserProfileRepositoryImple({
    required this.profileRemoteDataSource,
  });

  // ==============  UPLOAD PRFILE FILE DATA
  @override
  Future<Either<Failure, VendorProfileFileDataEntity>>
      uploadVendorProfileFileData({
    required Map<String, String> protocolJson,
    required Map<String, String> fileExpiryJson,
    required Uint8List accountZipBytes,
    required Uint8List profileZipBytes,
  }) async {
    try {
      final result = await profileRemoteDataSource.uploadVendorProfileFileData(
          protocolJson: protocolJson,
          fileExpiryJson: fileExpiryJson,
          accountZipBytes: accountZipBytes,
          profileZipBytes: profileZipBytes);

      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  @override
  Future<Either<Failure, VendorProfileTextDataEntity>>
      uploadVendorProfileTextData(
          {String? firstName,
          String? lastName,
          String? location,
          String? accountType,
          String? businessName,
          String? lattitude,
          String? longitude,
          String? community,
          String? officialEmail,
          String? officialPhone,
          String? ownerIdNumber,
          String? ownerIdFullName,
          String? statePosition,
          bool? isOwner,
          String? address,
          bool? admitNotOwner,
          String? accountOwnerPhone,
          String? accountID,
          String? callType}) async {
    try {
      final result = await profileRemoteDataSource.uploadVendorProfileTextData(
          firstName: firstName,
          lastName: lastName,
          location: location,
          businessName: businessName,
          community: community,
          callType: callType,
          longitude: longitude,
          accountType: accountType,
          lattitude: lattitude,
          officialEmail: officialEmail,
          officialPhone: officialPhone,
          ownerIdNumber: ownerIdNumber,
          ownerIdFullName: ownerIdFullName,
          statePosition: statePosition,
          isOwner: isOwner,
          admitNotOwner: admitNotOwner,
          accountOwnerPhone: accountOwnerPhone,
          accountID: accountID,
          address: address);

      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  //  ============  GARAGE

  @override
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
    required int iAgreeToTerms,
    required String callType,
  }) async {
    try {
      final result = await profileRemoteDataSource.addGarageProfileTextData(
          accId: accId,
          firstName: firstName,
          lastName: lastName,
          email: email,
          phone: phone,
          garageEmail: garageEmail,
          businessPhone: businessPhone,
          garageName: garageName,
          accountType: accountType,
          location: location,
          long: long,
          lat: lat,
          garageLocation: garageLocation,
          country: country,
          address: address,
          iAgreeToTerms: iAgreeToTerms,
          callType: callType);

      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  @override
  Future<Either<Failure, GarageProfileUploadFileDataEntity>>
      uploadGarageProfileFileData(
          {required Map<String, String> protocolJson,
          required Map<String, String> fileExpiryJson,
          required Uint8List accountZipBytes,
          required Uint8List profileZipBytes}) async {
    try {
      final result = await profileRemoteDataSource.uploadGarageProfileFileData(
          protocolJson: protocolJson,
          fileExpiryJson: fileExpiryJson,
          accountZipBytes: accountZipBytes,
          profileZipBytes: profileZipBytes);

      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  @override
  Future<Either<Failure, GarageProfilesEntity>> garageProfiles(
      {required String accountIg, String? garageId}) async {
    try {
      final result = await profileRemoteDataSource.garageProfiles(
          accountIg: accountIg, garageId: garageId);
      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  // ============ NORMAL USER profile
  @override
  Future<Either<Failure, bool>> updateNormalUserProfile({
    required String accId,
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
  }) async {
    try {
      final result = await profileRemoteDataSource.updateNormalUserProfile(
        accId: accId,
        firstName: firstName,
        lastName: lastName,
        phone: phone,
        email: email,
      );
      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  @override
  Future<Either<Failure, GarageProfileUploadFileDataEntity>>
      normalUserProfileImage(
          {required Map<String, String> protocolJson,
          required Map<String, String> fileExpiryJson,
          required Uint8List accountZipBytes}) async {
    try {
      final result = await profileRemoteDataSource.normalUserProfileImageData(
        protocolJson: protocolJson,
        fileExpiryJson: fileExpiryJson,
        accountZipBytes: accountZipBytes,
      );

      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }
}
