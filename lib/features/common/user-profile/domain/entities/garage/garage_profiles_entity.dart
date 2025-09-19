import 'package:equatable/equatable.dart';

class GarageProfilesEntity extends Equatable {
  final bool status;
  final String message;
  final List<GarageEntity> garages;
  final AccountEntity account;

  const GarageProfilesEntity({
    required this.status,
    required this.message,
    required this.garages,
    required this.account,
  });

  @override
  List<Object?> get props => [status, message, garages, account];
}

class GarageEntity extends Equatable {
  final int id;
  final String graId;
  final String accId;
  final String garageEmail;
  final String businessPhone;
  final String garageName;
  final String garageLocation;
  final String country;
  final String location;
  final String longitude;
  final String latitude;
  final bool iAgreeToTerms;
  final String? stateId;
  final String? filesIdArray;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<GarageFileEntity> files;
  final List<NotificationEntity> notifications;

  const GarageEntity(
      {required this.id,
      required this.graId,
      required this.accId,
      required this.garageEmail,
      required this.businessPhone,
      required this.garageName,
      required this.garageLocation,
      required this.country,
      required this.location,
      required this.longitude,
      required this.latitude,
      required this.iAgreeToTerms,
      required this.stateId,
      required this.filesIdArray,
      required this.createdAt,
      required this.updatedAt,
      required this.files,
      required this.notifications});

  @override
  List<Object?> get props => [
        id,
        graId,
        accId,
        garageEmail,
        businessPhone,
        garageName,
        garageLocation,
        country,
        location,
        longitude,
        latitude,
        iAgreeToTerms,
        stateId,
        filesIdArray,
        createdAt,
        updatedAt,
        files
      ];
}

class NotificationEntity extends Equatable {
  final int id;
  final String accId;
  final String graId;
  final String notifiableId;
  final String type;
  final String data;
  final bool read;
  final String? readAt;
  final String createdAt;
  final String updatedAt;

  const NotificationEntity({
    required this.id,
    required this.accId,
    required this.graId,
    required this.notifiableId,
    required this.type,
    required this.data,
    required this.read,
    required this.readAt,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        accId,
        graId,
        notifiableId,
        type,
        data,
        read,
        readAt,
        createdAt,
        updatedAt,
      ];
}

class GarageFileEntity extends Equatable {
  final int id;
  final String accMediaId;
  final String accId;
  final String graId;
  final String? subVenId;
  final String? vendId;
  final String fileName;
  final String filePath;
  final int fileSize;
  final String mediaType;
  final DateTime uploadDate;
  final DateTime? expiryDate;
  final DateTime createdAt;
  final DateTime updatedAt;

  const GarageFileEntity({
    required this.id,
    required this.accMediaId,
    required this.accId,
    required this.graId,
    this.subVenId,
    this.vendId,
    required this.fileName,
    required this.filePath,
    required this.fileSize,
    required this.mediaType,
    required this.uploadDate,
    this.expiryDate,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        accMediaId,
        accId,
        graId,
        subVenId,
        vendId,
        fileName,
        filePath,
        fileSize,
        mediaType,
        uploadDate,
        expiryDate,
        createdAt,
        updatedAt
      ];
}

class AccountEntity extends Equatable {
  final String firstName;
  final String lastName;
  final String email;
  final String phone;

  const AccountEntity({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
  });

  @override
  List<Object?> get props => [firstName, lastName, email, phone];
}
