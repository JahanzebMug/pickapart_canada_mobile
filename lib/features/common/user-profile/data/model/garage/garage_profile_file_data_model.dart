import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_upload_profile_file_data_entity.dart';

class GarageProfileUploadFileDataModel
    extends GarageProfileUploadFileDataEntity {
  const GarageProfileUploadFileDataModel({
    required bool status,
    required String message,
    required UploadedFilesStateModel uploadedFilesState,
  }) : super(
          status: status,
          message: message,
          uploadedFilesState: uploadedFilesState,
        );

  factory GarageProfileUploadFileDataModel.fromJson(Map<String, dynamic> json) {
    return GarageProfileUploadFileDataModel(
      status: json['status'],
      message: json['message'],
      uploadedFilesState:
          UploadedFilesStateModel.fromJson(json['uploaded_files_state']),
    );
  }
}

class UploadedFilesStateModel extends UploadedFilesStateEntity {
  const UploadedFilesStateModel({
    required AccountModel account,
    required ProfileModel profile,
  }) : super(account: account, profile: profile);

  factory UploadedFilesStateModel.fromJson(Map<String, dynamic> json) {
    return UploadedFilesStateModel(
      account: AccountModel.fromJson(json['account']),
      profile: ProfileModel.fromJson(json['profile']),
    );
  }
}

// class AccountModel extends AccountEntity {
//   const AccountModel({required Map<String, FileModel> files})
//       : super(files: files);

//   factory AccountModel.fromJson(Map<String, dynamic> json) {
//     return AccountModel(
//       files: json.map((key, value) => MapEntry(key, FileModel.fromJson(value))),
//     );
//   }
// }

// class ProfileModel extends ProfileEntity {
//   const ProfileModel({required Map<String, FileModel> files})
//       : super(files: files);

//   factory ProfileModel.fromJson(Map<String, dynamic> json) {
//     return ProfileModel(
//       files: json.map((key, value) => MapEntry(key, FileModel.fromJson(value))),
//     );
//   }
// }

class AccountModel extends AccountEntity {
  const AccountModel({required Map<String, FileModel> files})
      : super(files: files);

  factory AccountModel.fromJson(dynamic json) {
    if (json is Map<String, dynamic>) {
      return AccountModel(
        files:
            json.map((key, value) => MapEntry(key, FileModel.fromJson(value))),
      );
    }
    // If it's an empty list or unexpected type, return an empty map
    return const AccountModel(files: {});
  }
}

class ProfileModel extends ProfileEntity {
  const ProfileModel({required Map<String, FileModel> files})
      : super(files: files);

  factory ProfileModel.fromJson(dynamic json) {
    if (json is Map<String, dynamic>) {
      return ProfileModel(
        files:
            json.map((key, value) => MapEntry(key, FileModel.fromJson(value))),
      );
    }
    // If it's an empty list or unexpected type, return an empty map
    return const ProfileModel(files: {});
  }
}

class FileModel extends FileEntity {
  const FileModel({
    required bool uploaded,
    required String url,
    required String mediaType,
    required int fileSize,
  }) : super(
            uploaded: uploaded,
            url: url,
            mediaType: mediaType,
            fileSize: fileSize);

  factory FileModel.fromJson(Map<String, dynamic> json) {
    return FileModel(
      uploaded: json['uploaded'],
      url: json['url'],
      mediaType: json['media_type'],
      fileSize: json['file_size'],
    );
  }
}
