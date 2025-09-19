

import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/add_part_images.entity.dart';

class AddPartImagesModel extends AddPartImagesEntity {
  const AddPartImagesModel({
    required bool status,
    required String message,
    required UploadedFilesStateModel uploadedFilesState,
  }) : super(
          status: status,
          message: message,
          uploadedFilesState: uploadedFilesState,
        );

  // ================== SAFE FACTORY (handles map/list/null) ==================
  factory AddPartImagesModel.fromJson(Map<String, dynamic> json) {
    final rawUfs = json['uploaded_files_state'];
    final UploadedFilesStateModel ufs = (rawUfs is Map<String, dynamic>)
        ? UploadedFilesStateModel.fromJson(rawUfs)
        : UploadedFilesStateModel.empty(); // covers null or []

    return AddPartImagesModel(
      status: (json['status'] as bool?) ?? false,
      message: (json['message'] as String?) ?? '',
      uploadedFilesState: ufs,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'uploaded_files_state':
          (uploadedFilesState as UploadedFilesStateModel).toJson(),
    };
  }
}

class UploadedFilesStateModel extends UploadedFilesStateEntity {
  const UploadedFilesStateModel({
    required Map<String, PartImageModel> partImages,
  }) : super(partImages: partImages);

  // Convenience for empty state
  factory UploadedFilesStateModel.empty() =>
      const UploadedFilesStateModel(partImages: {});

  // ================== SAFE FACTORY (handles map/list/null) ==================
  factory UploadedFilesStateModel.fromJson(Map<String, dynamic> json) {
    final raw = json['part_images'];

    final Map<String, PartImageModel> mapped = {};

    if (raw == null) {
    } else if (raw is Map<String, dynamic>) {
      raw.forEach((key, value) {
        if (value is Map<String, dynamic>) {
          mapped[key] = PartImageModel.fromJson(value);
        }
      });
    } else if (raw is List) {
      for (var i = 0; i < raw.length; i++) {
        final item = raw[i];
        if (item is Map<String, dynamic>) {
          mapped['$i'] = PartImageModel.fromJson(item);
        }
      }
    } else {
      // Unknown shape: ignore gracefully
    }

    return UploadedFilesStateModel(partImages: mapped);
  }

  Map<String, dynamic> toJson() {
    return {
      'part_images': partImages.map(
        (key, value) => MapEntry(key, (value as PartImageModel).toJson()),
      ),
    };
  }
}

class PartImageModel extends PartImageEntity {
  const PartImageModel({
    required bool uploaded,
    required String url,
    required String mediaType,
    required int fileSize,
  }) : super(
          uploaded: uploaded,
          url: url,
          mediaType: mediaType,
          fileSize: fileSize,
        );

  factory PartImageModel.fromJson(Map<String, dynamic> json) {
    return PartImageModel(
      uploaded: (json['uploaded'] as bool?) ?? false,
      url: (json['url'] as String?) ?? '',
      mediaType: (json['media_type'] as String?) ?? '',
      fileSize: (json['file_size'] as num?)?.toInt() ?? 0,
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
