
import 'package:equatable/equatable.dart';

class GarageProfileUploadFileDataEntity extends Equatable {
  final bool status;
  final String message;
  final UploadedFilesStateEntity uploadedFilesState;

  const GarageProfileUploadFileDataEntity({
    required this.status,
    required this.message,
    required this.uploadedFilesState,
  });

  @override
  List<Object?> get props => [status, message, uploadedFilesState];
}

class UploadedFilesStateEntity extends Equatable {
  final AccountEntity account;
  final ProfileEntity profile;

  const UploadedFilesStateEntity({
    required this.account,
    required this.profile,
  });

  @override
  List<Object?> get props => [account, profile];
}

class AccountEntity extends Equatable {
  final Map<String, FileEntity> files;

  const AccountEntity({required this.files});

  @override
  List<Object?> get props => [files];
}

class ProfileEntity extends Equatable {
  final Map<String, FileEntity> files;

  const ProfileEntity({required this.files});

  @override
  List<Object?> get props => [files];
}

class FileEntity extends Equatable {
  final bool uploaded;
  final String url;
  final String mediaType;
  final int fileSize;

  const FileEntity({
    required this.uploaded,
    required this.url,
    required this.mediaType,
    required this.fileSize,
  });

  @override
  List<Object?> get props => [uploaded, url, mediaType, fileSize];
}
