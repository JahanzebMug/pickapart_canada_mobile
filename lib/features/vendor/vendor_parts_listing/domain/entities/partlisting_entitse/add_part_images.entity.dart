import 'package:equatable/equatable.dart';

class AddPartImagesEntity extends Equatable {
  final bool status;
  final String message;
  final UploadedFilesStateEntity uploadedFilesState;

  const AddPartImagesEntity({
    required this.status,
    required this.message,
    required this.uploadedFilesState,
  });

  @override
  List<Object?> get props => [status, message, uploadedFilesState];
}

class UploadedFilesStateEntity extends Equatable {
  final Map<String, PartImageEntity> partImages;

  const UploadedFilesStateEntity({
    required this.partImages,
  });

  @override
  List<Object?> get props => [partImages];
}

class PartImageEntity extends Equatable {
  final bool uploaded;
  final String url;
  final String mediaType;
  final int fileSize;

  const PartImageEntity({
    required this.uploaded,
    required this.url,
    required this.mediaType,
    required this.fileSize,
  });

  @override
  List<Object?> get props => [uploaded, url, mediaType, fileSize];
}
