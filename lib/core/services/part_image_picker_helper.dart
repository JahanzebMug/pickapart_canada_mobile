//================== IMAGE & FILE PICKER HELPER ==================
// Place in: lib/core/utils/image_file_picker_helper.dart

import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class ImageFilePickerHelper {
  static final ImagePicker _picker = ImagePicker();

  //================== INTERNAL: TIMESTAMP ==================
  static String _stamp() =>
      DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());

  //================== PICK IMAGES: GALLERY (MULTI) ==================
  static Future<List<PlatformFile>> pickImagesFromGallery({
    required int currentCount,
    int maxImages = 10, // cap
    String namePrefix = 'Part_img',
  }) async {
    if (currentCount >= maxImages) return [];

    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'gif', 'webp'],
      allowMultiple: true,
      withData: true,
    );
    if (result == null) return [];

    final remaining = maxImages - currentCount;
    final valid = result.files
        .where((f) => ['jpg', 'jpeg', 'png', 'gif', 'webp']
            .contains(f.extension?.toLowerCase()))
        .take(remaining)
        .toList();

    // Build renamed items
    final List<PlatformFile> renamed = [];
    for (int i = 0; i < valid.length; i++) {
      final original = valid[i];
      final ext = (original.extension ?? 'jpg').toLowerCase();
      final index = currentCount + i + 1;
      final newFile = PlatformFile(
        name: '$namePrefix${index}_${_stamp()}.$ext',
        path: original.path,
        bytes: original.bytes,
        size: original.size,
      );
      renamed.add(newFile);

      // Log file name
      debugPrint('*********** FILE NAME: ${newFile.name}');
    }
    return renamed;
  }

  //================== PICK IMAGE: CAMERA (SINGLE) ==================
  static Future<PlatformFile?> pickImageFromCamera({
    required int currentCount,
    int maxImages = 10,
    String namePrefix = 'Part_img',
  }) async {
    if (currentCount >= maxImages) return null;

    final picked = await _picker.pickImage(source: ImageSource.camera);
    if (picked == null) return null;

    final file = File(picked.path);
    final fileBytes = await file.readAsBytes();
    final ext = picked.path.split('.').last.toLowerCase();
    final index = currentCount + 1;

    final newFile = PlatformFile(
      name: '$namePrefix${index}_${_stamp()}.$ext',
      path: picked.path,
      bytes: fileBytes,
      size: fileBytes.length,
    );

    // Log file name
    debugPrint('*********** FILE NAME: ${newFile.name}');

    return newFile;
  }

  //================== PICK PDF (SINGLE) ==================
  static Future<PlatformFile?> pickPdfFile({
    String namePrefix = 'Q_&_A',
  }) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      withData: true,
    );
    if (result == null || result.files.isEmpty) return null;

    final original = result.files.first;
    const ext = 'pdf';

    final newFile = PlatformFile(
      name: '${namePrefix}_${_stamp()}.$ext',
      path: original.path,
      bytes: original.bytes,
      size: original.size,
    );

    // Log file name
    debugPrint('*********** FILE NAME: ${newFile.name}');

    return newFile;
  }
}
