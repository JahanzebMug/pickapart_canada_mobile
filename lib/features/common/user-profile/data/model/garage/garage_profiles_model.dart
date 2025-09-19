import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_profiles_entity.dart';

class GarageProfilesModel extends GarageProfilesEntity {
  const GarageProfilesModel({
    required super.status,
    required super.message,
    required super.garages,
    required super.account,
  });

  factory GarageProfilesModel.fromJson(Map<String, dynamic> json) {
    return GarageProfilesModel(
      status: json['status'],
      message: json['message'],
      garages: (json['data']['garages'] as List)
          .map((e) => GarageModel.fromJson(e))
          .toList(),
      account: AccountModel.fromJson(json['data']['account']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "message": message,
      "data": {
        "garages": garages.map((e) => (e as GarageModel).toJson()).toList(),
        "account": (account as AccountModel).toJson(),
      }
    };
  }
}

class GarageModel extends GarageEntity {
  const GarageModel({
    required super.id,
    required super.graId,
    required super.accId,
    required super.garageEmail,
    required super.businessPhone,
    required super.garageName,
    required super.garageLocation,
    required super.country,
    required super.location,
    required super.longitude,
    required super.latitude,
    required super.iAgreeToTerms,
    required super.stateId,
    required super.filesIdArray,
    required super.createdAt,
    required super.updatedAt,
    required super.files,
    required super.notifications,
  });

  factory GarageModel.fromJson(Map<String, dynamic> json) {
    return GarageModel(
      id: json['id'] ?? 0,
      graId: json['gra_id'] ?? "",
      accId: json['acc_id'] ?? "",
      garageEmail: json['garage_email'] ?? "",
      businessPhone: json['business_phone'] ?? "",
      garageName: json['garage_name'] ?? "",
      garageLocation: json['garage_location'] ?? "",
      country: json['country'] ?? "",
      location: json['location'] ?? "",
      longitude: json['long'] ?? "",
      latitude: json['lat'] ?? "",
      iAgreeToTerms: json['iAgreeToTerms'] ?? "",
      stateId: json['state_id'] ?? "",
      filesIdArray: json['files_id_array'] ?? "",
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      files: (json['files'] as List)
          .map((e) => GarageFileModel.fromJson(e))
          .toList(),
      notifications: (json['notification'] as List? ?? [])
          .map((e) => NotificationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "gra_id": graId,
      "acc_id": accId,
      "garage_email": garageEmail,
      "business_phone": businessPhone,
      "garage_name": garageName,
      "garage_location": garageLocation,
      "country": country,
      "location": location,
      "long": longitude,
      "lat": latitude,
      "iAgreeToTerms": iAgreeToTerms,
      "state_id": stateId,
      "files_id_array": filesIdArray,
      "created_at": createdAt.toIso8601String(),
      "updated_at": updatedAt.toIso8601String(),
      "files": files.map((e) => (e as GarageFileModel).toJson()).toList(),
    };
  }
}

class GarageFileModel extends GarageFileEntity {
  const GarageFileModel({
    required super.id,
    required super.accMediaId,
    required super.accId,
    required super.graId,
    super.subVenId,
    super.vendId,
    required super.fileName,
    required super.filePath,
    required super.fileSize,
    required super.mediaType,
    required super.uploadDate,
    super.expiryDate,
    required super.createdAt,
    required super.updatedAt,
  });

  factory GarageFileModel.fromJson(Map<String, dynamic> json) {
    return GarageFileModel(
      id: json['id'],
      accMediaId: json['acc_media_id'],
      accId: json['acc_id'],
      graId: json['gra_id'],
      subVenId: json['sub_ven_id'],
      vendId: json['vend_id'],
      fileName: json['file_name'],
      filePath: json['file_path'],
      fileSize: json['file_size'],
      mediaType: json['media_type'],
      uploadDate: DateTime.parse(json['upload_date']),
      expiryDate: json['expiry_date'] != null
          ? DateTime.parse(json['expiry_date'])
          : null,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "acc_media_id": accMediaId,
      "acc_id": accId,
      "gra_id": graId,
      "sub_ven_id": subVenId,
      "vend_id": vendId,
      "file_name": fileName,
      "file_path": filePath,
      "file_size": fileSize,
      "media_type": mediaType,
      "upload_date": uploadDate.toIso8601String(),
      "expiry_date": expiryDate?.toIso8601String(),
      "created_at": createdAt.toIso8601String(),
      "updated_at": updatedAt.toIso8601String(),
    };
  }
}

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    required super.id,
    required super.accId,
    required super.graId,
    required super.notifiableId,
    required super.type,
    required super.data,
    required super.read,
    required super.readAt,
    required super.createdAt,
    required super.updatedAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    bool parseBool(dynamic v) {
      if (v is bool) return v;
      if (v is num) return v != 0;
      if (v is String) {
        final s = v.toLowerCase().trim();
        return s == 'true' || s == '1' || s == 'yes';
      }
      return false;
    }

    return NotificationModel(
      id: json['id'] ?? 0,
      accId: json['acc_id']?.toString() ?? '',
      graId: json['gra_id']?.toString() ?? '',
      notifiableId: json['notifiable_id']?.toString() ?? '',
      type: json['type']?.toString() ?? '',
      data: json['data']?.toString() ?? '',
      read: parseBool(json['read']),
      readAt: json['read_at']?.toString(),
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
    );
  }
}

class AccountModel extends AccountEntity {
  const AccountModel({
    required super.firstName,
    required super.lastName,
    required super.email,
    required super.phone,
  });

  factory AccountModel.fromJson(Map<String, dynamic> json) {
    return AccountModel(
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      phone: json['phone'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "firstName": firstName,
      "lastName": lastName,
      "email": email,
      "phone": phone,
    };
  }
}
