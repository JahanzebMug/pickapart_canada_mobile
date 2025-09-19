import 'package:picksapart/features/common/user-profile/domain/entities/vendor/vendor_profile_file_data_entity.dart';

// class VendorProfileFileDataModel extends VendorProfileFileDataEntity {
//   VendorProfileFileDataModel({
//     bool? status,
//     String? message,
//     UploadedFilesStateModel? uploadedFilesState,
//   }) : super(
//           status: status,
//           message: message,
//           uploadedFilesState: uploadedFilesState,
//         );

//   factory VendorProfileFileDataModel.fromJson(Map<String, dynamic> json) {
//     return VendorProfileFileDataModel(
//       status: json['status'] as bool?,
//       message: json['message'] as String?,
//       uploadedFilesState: json['uploaded_files_state'] != null
//           ? UploadedFilesStateModel.fromJson(
//               json['uploaded_files_state'] as Map<String, dynamic>)
//           : null,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'status': status,
//       'message': message,
//       'uploaded_files_state':
//           (uploadedFilesState as UploadedFilesStateModel?)?.toJson(),
//     };
//   }
// }

// class UploadedFilesStateModel extends UploadedFilesState {
//   UploadedFilesStateModel({
//     Map<String, AccountModel>? account,
//     Map<String, AccountModel>? profile,
//   }) : super(
//           account: account,
//           profile: profile,
//         );

//   factory UploadedFilesStateModel.fromJson(Map<String, dynamic> json) {
//     Map<String, AccountModel>? parseAccountMap(Map<String, dynamic>? jsonMap) {
//       if (jsonMap == null || jsonMap.isEmpty) return null;
//       return jsonMap.map((key, value) => MapEntry(
//             key,
//             AccountModel.fromJson(value as Map<String, dynamic>),
//           ));
//     }

//     Map<String, AccountModel>? parseProfile(dynamic profileData) {
//       if (profileData == null) return null;

//       // Handle case where profileData is a Map
//       if (profileData is Map<String, dynamic>) {
//         return profileData.map((key, value) => MapEntry(
//               key,
//               AccountModel.fromJson(value as Map<String, dynamic>),
//             ));
//       }

//       // Handle case where profileData is a List
//       if (profileData is List && profileData.isEmpty) {
//         return null; // If it's an empty list, return null.
//       }

//       throw Exception(
//           "Unexpected type for 'profile': ${profileData.runtimeType}");
//     }

//     return UploadedFilesStateModel(
//       account: parseAccountMap(json['account'] as Map<String, dynamic>?),
//       profile: parseProfile(json['profile']),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'account': account?.map(
//         (key, value) => MapEntry(key, (value as AccountModel).toJson()),
//       ),
//       'profile': profile?.map(
//         (key, value) => MapEntry(key, (value as AccountModel).toJson()),
//       ),
//     };
//   }
// }

// class AccountModel extends Account {
//   AccountModel({
//     bool? uploaded,
//     String? url,
//     String? mediaType,
//     int? fileSize,
//   }) : super(
//           uploaded: uploaded,
//           url: url,
//           mediaType: mediaType,
//           fileSize: fileSize,
//         );

//   factory AccountModel.fromJson(Map<String, dynamic> json) {
//     return AccountModel(
//       uploaded: json['uploaded'] as bool?,
//       url: json['url'] as String?,
//       mediaType: json['media_type'] as String?,
//       fileSize: json['file_size'] as int?,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'uploaded': uploaded,
//       'url': url,
//       'media_type': mediaType,
//       'file_size': fileSize,
//     };
//   }
// }

class VendorProfileFileDataModel extends VendorProfileFileDataEntity {
  VendorProfileFileDataModel({
    bool? status,
    String? message,
    UploadedFilesStateModel? uploadedFilesState,
  }) : super(
          status: status,
          message: message,
          uploadedFilesState: uploadedFilesState,
        );

  factory VendorProfileFileDataModel.fromJson(Map<String, dynamic> json) {
    return VendorProfileFileDataModel(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      uploadedFilesState: json['uploaded_files_state'] != null
          ? UploadedFilesStateModel.fromJson(
              json['uploaded_files_state'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'uploaded_files_state':
          (uploadedFilesState as UploadedFilesStateModel?)?.toJson(),
    };
  }
}

class UploadedFilesStateModel extends UploadedFilesState {
  UploadedFilesStateModel({
    Map<String, AccountModel>? account,
    Map<String, AccountModel>? profile,
  }) : super(
          account: account,
          profile: profile,
        );

  factory UploadedFilesStateModel.fromJson(Map<String, dynamic> json) {
    Map<String, AccountModel>? parseAccountMap(dynamic data) {
      if (data == null) return null;

      // Handle case where it's an empty list
      if (data is List && data.isEmpty) {
        return null;
      }

      // Handle case where it's a valid map
      if (data is Map<String, dynamic>) {
        return data.map((key, value) => MapEntry(
              key,
              AccountModel.fromJson(value as Map<String, dynamic>),
            ));
      }

      // Unexpected format
      throw Exception("Unexpected type for 'account': ${data.runtimeType}");
    }

    Map<String, AccountModel>? parseProfile(dynamic data) {
      if (data == null) return null;

      if (data is Map<String, dynamic>) {
        return data.map((key, value) => MapEntry(
              key,
              AccountModel.fromJson(value as Map<String, dynamic>),
            ));
      }

      if (data is List && data.isEmpty) {
        return null;
      }

      throw Exception("Unexpected type for 'profile': ${data.runtimeType}");
    }

    return UploadedFilesStateModel(
      account: parseAccountMap(json['account']),
      profile: parseProfile(json['profile']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'account': account?.map(
        (key, value) => MapEntry(key, (value as AccountModel).toJson()),
      ),
      'profile': profile?.map(
        (key, value) => MapEntry(key, (value as AccountModel).toJson()),
      ),
    };
  }
}

class AccountModel extends Account {
  AccountModel({
    bool? uploaded,
    String? url,
    String? mediaType,
    int? fileSize,
  }) : super(
          uploaded: uploaded,
          url: url,
          mediaType: mediaType,
          fileSize: fileSize,
        );

  factory AccountModel.fromJson(Map<String, dynamic> json) {
    return AccountModel(
      uploaded: json['uploaded'] as bool?,
      url: json['url'] as String?,
      mediaType: json['media_type'] as String?,
      fileSize: json['file_size'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uploaded': uploaded,
      'url': url,
      'media_type': mediaType,
      'file_size': fileSize,
    };
  }
}
