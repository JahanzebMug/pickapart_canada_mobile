// // ignore_for_file: avoid_web_libraries_in_flutter, use_build_context_synchronously

// ignore_for_file: use_build_context_synchronously, deprecated_member_use, unused_local_variable

import 'dart:io';
import 'dart:typed_data'; // For Uint8List
import 'dart:async'; // For Completer
import 'package:archive/archive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

class FilePickerPlatform {
  PlatformFile? emiratesIdFrontFileAccountOwner;
  PlatformFile? emiratesIdBackFileAccountOwner;
  PlatformFile? passportFileAccountOwner;
  PlatformFile? emiratesIdFrontFileBusinessOwner;
  PlatformFile? emiratesIdBackFileBusinessOwner;
  PlatformFile? passportFileBusinessOwner;
  PlatformFile? tradeLicenseFileBusinessOwner;
  PlatformFile? taxRegistrationFileBusinessOwner;
  PlatformFile? proofOfAddressFileBusinessOwner;
  PlatformFile? userProfilePicture;
  PlatformFile? businessLogo;

  ///   for garege
  PlatformFile? registrationCertificate;
  PlatformFile? proofOfLocation;

  List<PlatformFile> accountFiles = [];
  List<PlatformFile> profileFiles = [];

  List<PlatformFile> accountFilesGarage = [];
  List<PlatformFile> profileFilesGarage = [];

  

  Future<void> pickFileMobile(
    String fileType,
    BuildContext context, {
    String? fileExtension,
  }) async {
    try {
      String accId = MainBoxMixin.mainBox?.get(MainBoxKeys.accId.name) ?? '';
      if (accId.isEmpty) {
        throw Exception('Account ID (accId) is missing.');
      }

      accId = accId.replaceAll('/', '_');

      List<String> allowedExtensions = ['jpg', 'jpeg', 'png', 'pdf'];

      if (fileExtension != null) {
        allowedExtensions = [fileExtension.toLowerCase()];
      }

      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: false,
        type: FileType.custom,
        allowedExtensions: allowedExtensions,
      );

      if (result == null || result.files.isEmpty) {
        debugPrint('No file selected or file input canceled.');
        return;
      }

      PlatformFile selectedFile = result.files.first;
      debugPrint(
          'File selected: ${selectedFile.name}, type: ${selectedFile.extension}');

      if (!['jpg', 'jpeg', 'png', 'pdf'].contains(selectedFile.extension)) {
        throw Exception('Unsupported file type: ${selectedFile.extension}');
      }

      if (selectedFile.size > 5 * 1024 * 1024) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('File size exceeds 5MB')),
        );
        return;
      }

      // Handling the file data and renaming
      Uint8List fileData;
      if (selectedFile.bytes != null) {
        fileData = selectedFile.bytes!;
      } else if (selectedFile.path != null) {
        File file = File(selectedFile.path!);
        fileData = await file.readAsBytes(); // Read actual file content
      } else {
        throw Exception('File data is empty');
      }

      String newFileName;

      switch (fileType) {
        case FileTypeKeys.bussinessLogo:
          newFileName =

              // SessionController().selectedBussinessType ==
              //             BussinessTypes.serviceShop ||
              //         SessionController().profileApiCalltype == "Update"
              //     ? '${FileNameConvention.profile}_$accId.${selectedFile.extension}'
              //     :

              '${FileNameConvention.bProfile}_$accId.${selectedFile.extension}';
          businessLogo = PlatformFile(
              name: newFileName,
              bytes: fileData,
              size: selectedFile.size,
              path: selectedFile.path);
          break;
        case FileTypeKeys.tradeLicenseFileBusinessOwner:
          newFileName =
              '${FileNameConvention.trad}_$accId.${selectedFile.extension}';
          tradeLicenseFileBusinessOwner = PlatformFile(
              name: newFileName,
              bytes: fileData,
              size: selectedFile.size,
              path: selectedFile.path);
          break;
        case FileTypeKeys.taxRegistrationFileBusinessOwner:
          newFileName =
              '${FileNameConvention.tax}_$accId.${selectedFile.extension}';
          taxRegistrationFileBusinessOwner = PlatformFile(
              name: newFileName,
              bytes: fileData,
              size: selectedFile.size,
              path: selectedFile.path);
          break;
        case FileTypeKeys.proofOfAddressFileBusinessOwner:
          newFileName =
              '${FileNameConvention.proof}_$accId.${selectedFile.extension}';
          proofOfAddressFileBusinessOwner = PlatformFile(
              name: newFileName,
              bytes: fileData,
              size: selectedFile.size,
              path: selectedFile.path);
          break;
        case FileTypeKeys.emiratesIdFrontFileAccountOwner:
          newFileName =
              '${FileNameConvention.authPersonFront}_$accId.${selectedFile.extension}';
          emiratesIdFrontFileAccountOwner = PlatformFile(
              name: newFileName,
              bytes: fileData,
              size: selectedFile.size,
              path: selectedFile.path);
          break;
        case FileTypeKeys.emiratesIdBackFileAccountOwner:
          newFileName =
              '${FileNameConvention.authPersonBack}_$accId.${selectedFile.extension}';
          emiratesIdBackFileAccountOwner = PlatformFile(
              name: newFileName,
              bytes: fileData,
              size: selectedFile.size,
              path: selectedFile.path);
          break;
        case FileTypeKeys.passportFileAccountOwner:
          newFileName =
              '${FileNameConvention.passport}_$accId.${selectedFile.extension}';
          passportFileAccountOwner = PlatformFile(
              name: newFileName,
              bytes: fileData,
              size: selectedFile.size,
              path: selectedFile.path);
          break;
        case FileTypeKeys.emiratesIdFrontFileBusinessOwner:
          newFileName =
              '${FileNameConvention.emFront}_$accId.${selectedFile.extension}';
          emiratesIdFrontFileBusinessOwner = PlatformFile(
              name: newFileName,
              bytes: fileData,
              size: selectedFile.size,
              path: selectedFile.path);
          break;
        case FileTypeKeys.emiratesIdBackFileBusinessOwner:
          newFileName =
              '${FileNameConvention.emBack}_$accId.${selectedFile.extension}';
          emiratesIdBackFileBusinessOwner = PlatformFile(
              name: newFileName,
              bytes: fileData,
              size: selectedFile.size,
              path: selectedFile.path);
          break;
        case FileTypeKeys.passportFileBusinessOwner:
          newFileName =
              '${FileNameConvention.passport}_$accId.${selectedFile.extension}';
          passportFileBusinessOwner = PlatformFile(
              name: newFileName,
              bytes: fileData,
              size: selectedFile.size,
              path: selectedFile.path);
          break;
        case FileTypeKeys.userProfilePicture:
          newFileName =
              '${FileNameConvention.profile}_$accId.${selectedFile.extension}';
          userProfilePicture = PlatformFile(
              name: newFileName,
              bytes: fileData,
              size: selectedFile.size,
              path: selectedFile.path);
          break;

        case FileTypeKeys.registrationCertificate:
          newFileName =
              '${FileNameConvention.registrationCertificate}_$accId.${selectedFile.extension}';
          registrationCertificate = PlatformFile(
              name: newFileName,
              bytes: fileData,
              size: selectedFile.size,
              path: selectedFile.path);

        case FileTypeKeys.proofOfLocation:
          newFileName =
              '${FileNameConvention.proofOfLocation}_$accId.${selectedFile.extension}';
          proofOfLocation = PlatformFile(
              name: newFileName,
              bytes: fileData,
              size: selectedFile.size,
              path: selectedFile.path);
          break;
        default:
          throw Exception('Invalid file type specified: $fileType');
      }

      debugPrint('Renamed file saved: $newFileName');
    } catch (e, stacktrace) {
      debugPrint('Error picking file for $fileType: $e');
      debugPrint('Stacktrace: $stacktrace');
    }
  }

  Future<Uint8List?> getFileBytes(PlatformFile? file) async {
    if (file == null) return null;
    return file.bytes;
  }

  Future<Uint8List> compressFilesToZIP(List<PlatformFile> files,
      {String? password}) async {
    var encoder = ZipEncoder();
    var archive = Archive();

    for (var file in files) {
      ArchiveFile archiveFile =
          ArchiveFile(file.name, file.bytes!.length, file.bytes!);
      archive.addFile(archiveFile);
    }

    // Compress with best compression (level 9)
    List<int> zipData = encoder.encode(archive, level: 9);

    return Uint8List.fromList(zipData);
  }

  void populateAccountFiles() {
    accountFiles.clear();

    if (emiratesIdFrontFileAccountOwner != null) {
      accountFiles.add(emiratesIdFrontFileAccountOwner!);
    }
    if (emiratesIdBackFileAccountOwner != null) {
      accountFiles.add(emiratesIdBackFileAccountOwner!);
    }
    if (passportFileAccountOwner != null) {
      accountFiles.add(passportFileAccountOwner!);
    }
    if (emiratesIdFrontFileBusinessOwner != null) {
      accountFiles.add(emiratesIdFrontFileBusinessOwner!);
    }
    if (emiratesIdBackFileBusinessOwner != null) {
      accountFiles.add(emiratesIdBackFileBusinessOwner!);
    }
    if (passportFileBusinessOwner != null) {
      accountFiles.add(passportFileBusinessOwner!);
    }
    if (userProfilePicture != null) {
      accountFiles.add(userProfilePicture!);
    }

    debugPrint('Account Files: ${accountFiles.map((f) => f.name).toList()}');
  }

  void populateProfileFiles() {
    profileFiles.clear();
    if (businessLogo != null) {
      profileFiles.add(businessLogo!);
    }
    if (tradeLicenseFileBusinessOwner != null) {
      profileFiles.add(tradeLicenseFileBusinessOwner!);
    }
    if (taxRegistrationFileBusinessOwner != null) {
      profileFiles.add(taxRegistrationFileBusinessOwner!);
    }
    if (proofOfAddressFileBusinessOwner != null) {
      profileFiles.add(proofOfAddressFileBusinessOwner!);
    }

    if (registrationCertificate != null) {
      accountFiles.add(registrationCertificate!);
    }

    if (proofOfLocation != null) {
      profileFiles.add(proofOfLocation!);
    }

    debugPrint('Profile Files: ${profileFiles.map((f) => f.name).toList()}');
  }

  ///  ========================   POPULATE  ACCOUNT AND PROFILE FILES FOR GARAVE

  void populateProfileFilesGarage() {
    profileFilesGarage.clear();

    if (businessLogo != null) {
      profileFilesGarage.add(businessLogo!);
    }
    if (registrationCertificate != null) {
      profileFilesGarage.add(registrationCertificate!);
    }

    if (proofOfLocation != null) {
      profileFilesGarage.add(proofOfLocation!);
    }

    debugPrint(
        'Profile Files: ${profileFilesGarage.map((f) => f.name).toList()}');
  }

  Uint8List encryptFile(String password, Uint8List fileData) {
    final key =
        encrypt.Key.fromUtf8(password.padRight(32, ' ').substring(0, 32));

    final cipher = encrypt.Encrypter(encrypt.AES(key));

    final encrypted = cipher.encryptBytes(fileData);

    return encrypted.bytes;
  }
}
