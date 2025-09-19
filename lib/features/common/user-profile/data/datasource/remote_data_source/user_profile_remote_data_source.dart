// ignore_for_file: deprecated_member_use, avoid_print, depend_on_referenced_packages

import 'package:archive/archive.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/helper/file_picker_helper/file_picker.dart';
import 'package:picksapart/core/network/dio_client.dart';
import 'package:picksapart/core/network/list_api.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/features/common/user-profile/data/datasource/local_data_source/garage_profile_cache.dart';
import 'package:picksapart/features/common/user-profile/data/datasource/local_data_source/user_profile_local_data_source.dart';
import 'package:picksapart/features/common/user-profile/data/model/garage/garage_profile_file_data_model.dart';
import 'package:picksapart/features/common/user-profile/data/model/garage/garage_profile_text_data_model.dart';
import 'package:picksapart/features/common/user-profile/data/model/garage/garage_profiles_model.dart';
import 'package:picksapart/features/common/user-profile/data/model/vendor/vendor_profile_file_data_model.dart';
import 'package:picksapart/features/common/user-profile/data/model/vendor/vendor_profile_text_data_model.dart';
import 'package:http_parser/http_parser.dart';

abstract interface class UserProfileRemoteDataSource {
  Future<VendorProfileTextDataModel> uploadVendorProfileTextData(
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
      bool? admitNotOwner,
      String? address,
      String? accountOwnerPhone,
      String? accountID,
      String? callType});

  // ====================== UPLOAD USER PROFILE FILE DATA

  Future<VendorProfileFileDataModel> uploadVendorProfileFileData({
    required Map<String, String> protocolJson,
    required Map<String, String> fileExpiryJson,
    required Uint8List accountZipBytes,
    required Uint8List profileZipBytes,
  });

  ///   ============ GARAGE
  Future<GarageProfileModel> addGarageProfileTextData({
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
  });

  Future<GarageProfileUploadFileDataModel> uploadGarageProfileFileData({
    required Map<String, String> protocolJson,
    required Map<String, String> fileExpiryJson,
    required Uint8List accountZipBytes,
    required Uint8List profileZipBytes,
  });

  ///.  NORMAL USER PROFILE IMAGE UPDATE
  Future<GarageProfileUploadFileDataModel> normalUserProfileImageData({
    required Map<String, String> protocolJson,
    required Map<String, String> fileExpiryJson,
    required Uint8List accountZipBytes,
  });
  // ============  GET GARAGE PROFILES

  Future<GarageProfilesModel> garageProfiles({
    required String accountIg,
    String? garageId,
  });

  // /// ============ NORMAL USER UPDATE PROFILE
  Future<bool> updateNormalUserProfile({
    required String accId,
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
  });
}

class UserProfileRemoteDataSourceImpl implements UserProfileRemoteDataSource {
  final DioClient dioClient;
  final FilePickerPlatform filePickerPlatform;
  final UserProfileLocalDataSource userProfileLocalDataSource;
  final GarageProfilesLocalDataSource garageProfilesLocalDataSource;

  UserProfileRemoteDataSourceImpl(
      {required this.dioClient,
      required this.filePickerPlatform,
      required this.userProfileLocalDataSource,
      required this.garageProfilesLocalDataSource});

  @override
  Future<VendorProfileTextDataModel> uploadVendorProfileTextData(
      {String? firstName,
      String? lastName,
      String? location,
      String? lattitude,
      String? accountType,
      String? businessName,
      String? longitude,
      String? community,
      String? officialEmail,
      String? officialPhone,
      String? ownerIdNumber,
      String? ownerIdFullName,
      String? statePosition,
      bool? isOwner,
      bool? admitNotOwner,
      String? accountOwnerPhone,
      String? accountID,
      String? address,
      String? callType}) async {
    String email = MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";
    Map<String, dynamic> data = {
      "main": 1,
      "firstName": firstName,
      "lastName": lastName,
      "email": email,
      "location": community,
      "business_name": businessName,
      "account_type": accountType,
      "address": address,
      "lat": lattitude,
      "long": longitude,
      "country": location,
      "official_email": officialEmail,
      "official_phone": officialPhone,
      "owner_id_number": ownerIdNumber,
      "owner_id_full_name": ownerIdFullName,
      "state_position": statePosition,
      "isOwner": isOwner == true ? 1 : 0,
      "i_admit_not_owner": admitNotOwner == true ? 1 : 0,
      "phone": accountOwnerPhone
    };

    Map<String, dynamic> data2 = {
      "vend_id": VendorSessionController().vandorId,
      "main": 1,
      "firstName": firstName,
      "lastName": lastName,
      "location": community,
      "email": email,
      "business_name": businessName,
      "account_type": accountType,
      "lat": lattitude,
      "long": longitude,
      "country": location,
      "address": address,
      "official_email": officialEmail,
      "official_phone": officialPhone,
      "owner_id_number": ownerIdNumber,
      "owner_id_full_name": ownerIdFullName,
      "state_position": statePosition,
      "isOwner": isOwner == true ? 1 : 0,
      "i_admit_not_owner": admitNotOwner == true ? 1 : 0,
      "phone": accountOwnerPhone
    };

    var url =
        "${ListAPI.createProfileById}?acc_id=$accountID&owner_id_number=$ownerIdNumber";
    var url1 = ListAPI.updateVendorProfile;

    final result = await dioClient.postRequest<VendorProfileTextDataModel>(
        callType == "Add" ? url : url1,
        data: callType == "Add" ? data : data2, converter: (response) {
      return VendorProfileTextDataModel.fromJson(response);
    });

    return result.fold((l) {
      throw ServerException(false, l.toString());
    }, (respose) {
      if (respose.status == false) {
        throw ServerException(false, respose.message ?? "");
      } else {
        return respose;
      }
    });
  }

  @override
  Future<VendorProfileFileDataModel> uploadVendorProfileFileData({
    required Map<String, String> protocolJson,
    required Map<String, String> fileExpiryJson,
    required Uint8List accountZipBytes,
    required Uint8List profileZipBytes,
  }) async {
    try {
      Dio dio = Dio();
      String token = MainBoxMixin.mainBox?.get(MainBoxKeys.token.name) ?? "";

      // var uuid = const Uuid();
      // String requestId = uuid.v4();

      if (accountZipBytes.isEmpty) {
        throw Exception('Account ZIP file is empty.');
      }
      if (profileZipBytes.isEmpty) {
        throw Exception('Profile ZIP file is empty.');
      }

      // Function to extract and print file names from a ZIP archive
      void printZipFileNames(Uint8List zipBytes, String zipName) {
        final archive = ZipDecoder().decodeBytes(
          zipBytes,
          password:
              r"$2y$10$WB_H7GtztwTbl6WI7._6b.tAzeoK7SmONIsrhGRCfHOFk6x1DeVam",
        );
        debugPrint('Files in $zipName:');
        for (final file in archive.files) {
          debugPrint(file.name);
        }
      }

      // Print file names for debugging
      printZipFileNames(accountZipBytes, 'account.zip');
      printZipFileNames(profileZipBytes, 'profile.zip');

      FormData formData = FormData.fromMap({
        'upload_protocol': protocolJson['upload_protocol'],
        'file_expiry_data': fileExpiryJson['file_expiry_data'],
        'account_files': MultipartFile.fromBytes(
          accountZipBytes,
          filename: 'account.zip',
          contentType: MediaType('application', 'zip'),
        ),
        'profile_files': MultipartFile.fromBytes(
          profileZipBytes,
          filename: 'profile.zip',
          contentType: MediaType('application', 'zip'),
        ),
      });

      debugPrint("Form data: $formData");

      final headers = {
        'Content-Type': 'multipart/form-data',
        'Authorization': token,
      };

      Response response = await dio.post(
        'https://api-files-magangment-service.pick-a-part.ca/api/upload-imagesOrDoc-by-id',
        data: formData,
        options: Options(
          headers: headers,
        ),
      );

      // Debugging the response
      debugPrint('Response status: ${response.statusCode}');
      debugPrint('Response data: ${response.data}');
      debugPrint('Response headers: ${response.headers}');
      debugPrint('Response request: ${response.requestOptions}');

      return VendorProfileFileDataModel.fromJson(response.data);
    } catch (e) {
      throw ServerException(false, e.toString());
    }
  }

  // ================== GARAGE ================================
  @override
  Future<GarageProfileModel> addGarageProfileTextData({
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
    ///   ==============  FOR ADDING PROFILE
    Map<String, dynamic> data = {
      "acc_id": accId,
      "firstName": firstName,
      "lastName": lastName,
      "email": email,
      "phone": phone,
      "garage_email": garageEmail,
      "business_phone": businessPhone,
      "garage_name": garageName,
      "account_type": accountType,
      "location": country,
      "long": long,
      "lat": lat,
      "garage_location": garageLocation,
      "country": location,
      "iAgreeToTerms": iAgreeToTerms
    };

    ///   ==============  FOR UPDATING PROFILE

    Map<String, dynamic> data2 = {
      "gra_id": SessionController().garageId,
      "acc_id": accId,
      "firstName": firstName,
      "lastName": lastName,
      "email": email,
      "phone": phone,
      "garage_email": garageEmail,
      "business_phone": businessPhone,
      "garage_name": garageName,
      "account_type": accountType,
      "location": country,
      "long": long,
      "lat": lat,
      "garage_location": garageLocation,
      "country": location,
      "iAgreeToTerms": iAgreeToTerms
    };

    var url = ListAPI.createGarageProfileById;
    var updateurl = ListAPI.updateGarageProfileById;

    final result = await dioClient.postRequest<GarageProfileModel>(
        callType == "Add" ? url : updateurl,
        data: callType == "Add" ? data : data2,
        isIsolate: kIsWeb ? false : true, converter: (response) {
      return GarageProfileModel.fromJson(response);
    });

    return result.fold((l) {
      throw ServerException(false, l.toString());
    }, (respose) {
      if (respose.status == false) {
        throw ServerException(false, respose.message);
      } else {
        return respose;
      }
    });
  }

  @override
  Future<GarageProfileUploadFileDataModel> uploadGarageProfileFileData(
      {required Map<String, String> protocolJson,
      required Map<String, String> fileExpiryJson,
      required Uint8List accountZipBytes,
      required Uint8List profileZipBytes}) async {
    try {
      Dio dio = Dio();
      String token = MainBoxMixin.mainBox?.get(MainBoxKeys.token.name) ?? "";

      // var uuid = const Uuid();
      // String requestId = uuid.v4();

      if (accountZipBytes.isEmpty) {
        throw Exception('Account ZIP file is empty.');
      }
      if (profileZipBytes.isEmpty) {
        throw Exception('Profile ZIP file is empty.');
      }

      // Function to extract and print file names from a ZIP archive
      void printZipFileNames(Uint8List zipBytes, String zipName) {
        final archive = ZipDecoder().decodeBytes(
          zipBytes,
          password:
              r"$2y$10$WB_H7GtztwTbl6WI7._6b.tAzeoK7SmONIsrhGRCfHOFk6x1DeVam",
        );
        debugPrint('Files in $zipName:');
        for (final file in archive.files) {
          debugPrint(file.name);
        }
      }

      // Print file names for debugging
      printZipFileNames(accountZipBytes, 'account.zip');
      printZipFileNames(profileZipBytes, 'profile.zip');

      FormData formData = FormData.fromMap({
        'upload_protocol': protocolJson['upload_protocol'],
        'file_expiry_data': fileExpiryJson['file_expiry_data'],
        'account_files': MultipartFile.fromBytes(
          accountZipBytes,
          filename: 'account.zip',
          contentType: MediaType('application', 'zip'),
        ),
        'profile_files': MultipartFile.fromBytes(
          profileZipBytes,
          filename: 'profile.zip',
          contentType: MediaType('application', 'zip'),
        ),
      });

      debugPrint("Form data: $formData");

      final headers = {
        'Content-Type': 'multipart/form-data',
        'Authorization': token,
      };
      Response response = await dio.post(
        'https://api-files-magangment-service.pick-a-part.ca/api/upload-imagesOrDoc-by-id',
        data: formData,
        options: Options(
          headers: headers,
        ),
      );

      // Debugging the response
      debugPrint('Response status: ${response.statusCode}');
      debugPrint('Response data: ${response.data}');
      debugPrint('Response headers: ${response.headers}');
      debugPrint('Response request: ${response.requestOptions}');

      return GarageProfileUploadFileDataModel.fromJson(response.data);
    } catch (e) {
      throw ServerException(false, e.toString());
    }
  }

  @override
  Future<GarageProfilesModel> garageProfiles(
      {required String accountIg, String? garageId}) async {
    var url = "${ListAPI.garageProfiles}?acc_id=$accountIg&gra_id=$garageId";

    final result = await dioClient.postRequest<GarageProfilesModel>(url,
        converter: (response) {
      return GarageProfilesModel.fromJson(response);
    });

    return result.fold((l) {
      throw ServerException(false, l.toString());
    }, (respose) {
      if (respose.status == false) {
        throw ServerException(false, respose.message);
      } else {
        return respose;
      }
    });
  }

  // ============ NORMAL USER UPDATE PROFILE
  @override
  Future<bool> updateNormalUserProfile({
    required String accId,
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
  }) async {
    final data = {
      "acc_id": accId,
      "firstName": firstName,
      "lastName": lastName,
      "phone": phone,
    };
    var url = ListAPI.updateNormalUser;

    final result = await dioClient.postRequest<Map<String, dynamic>>(
      url,
      data: data,
      converter: (response) => response, // keep raw map
    );

    return result.fold((l) {
      throw ServerException(false, l.toString());
    }, (response) {
      if (response['status'] == true) {
        userProfileLocalDataSource.saveUserData(
            firstName: firstName,
            lastName: lastName,
            phone: phone,
            email: email);
        SessionController().setNormalUserData(
            firstName: firstName,
            lastName: lastName,
            phone: phone,
            email: email);
        return true;
      } else {
        throw ServerException(false, response['message'] ?? 'Update failed');
      }
    });
  }

  /// =========== NORMAL USER PROFILE IMAGE UPDATE
  @override
  Future<GarageProfileUploadFileDataModel> normalUserProfileImageData(
      {required Map<String, String> protocolJson,
      required Map<String, String> fileExpiryJson,
      required Uint8List accountZipBytes}) async {
    try {
      Dio dio = Dio();
      String token = MainBoxMixin.mainBox?.get(MainBoxKeys.token.name) ?? "";

      // var uuid = const Uuid();
      // String requestId = uuid.v4();

      if (accountZipBytes.isEmpty) {
        throw Exception('Account ZIP file is empty.');
      }

      // Function to extract and print file names from a ZIP archive
      void printZipFileNames(Uint8List zipBytes, String zipName) {
        final archive = ZipDecoder().decodeBytes(
          zipBytes,
          password:
              r"$2y$10$WB_H7GtztwTbl6WI7._6b.tAzeoK7SmONIsrhGRCfHOFk6x1DeVam",
        );
        debugPrint('Files in $zipName:');
        for (final file in archive.files) {
          debugPrint(file.name);
        }
      }

      // Print file names for debugging
      printZipFileNames(accountZipBytes, 'account.zip');

      FormData formData = FormData.fromMap({
        'upload_protocol': protocolJson['upload_protocol'],
        'file_expiry_data': fileExpiryJson['file_expiry_data'],
        'account_files': MultipartFile.fromBytes(
          accountZipBytes,
          filename: 'account.zip',
          contentType: MediaType('application', 'zip'),
        ),
      });

      debugPrint("Form data: $formData");

      final headers = {
        'Content-Type': 'multipart/form-data',
        'Authorization': token,
      };
      Response response = await dio.post(
        'https://api-files-magangment-service.pick-a-part.ca/api/upload-imagesOrDoc-by-id',
        data: formData,
        options: Options(
          headers: headers,
        ),
      );

      // Debugging the response
      debugPrint('Response status: ${response.statusCode}');
      debugPrint('Response data: ${response.data}');
      debugPrint('Response headers: ${response.headers}');
      debugPrint('Response request: ${response.requestOptions}');

      return GarageProfileUploadFileDataModel.fromJson(response.data);
    } catch (e) {
      throw ServerException(false, e.toString());
    }
  }
}
