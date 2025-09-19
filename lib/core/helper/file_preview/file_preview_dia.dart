// ignore_for_file: use_build_context_synchronously

import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mime/mime.dart';
import 'package:pdfx/pdfx.dart';

class FilePreviewServiceDia {
  static Future<void> previewFile({
    required BuildContext context,
    required String fileUrl,
    required ScaffoldMessengerState scaffoldMessenger,
  }) async {
    final fileBytes = await _fetchFileBytes(fileUrl, scaffoldMessenger);
    if (fileBytes == null) return;

    final mimeType =
        lookupMimeType(fileUrl) ?? lookupMimeType('', headerBytes: fileBytes);

    if (mimeType != null && mimeType.startsWith('application/pdf')) {
      _showPdfPreviewDialog(context, fileBytes);
    } else if (mimeType != null && mimeType.startsWith('image/')) {
      _showImagePreviewDialog(context, fileBytes);
    } else {
      _showErrorSnackBar(scaffoldMessenger, 'Unsupported file type.');
    }
  }

  /// Fetch file bytes from URL
  static Future<Uint8List?> _fetchFileBytes(
      String url, ScaffoldMessengerState scaffoldMessenger) async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return response.bodyBytes;
      } else {
        _showErrorSnackBar(scaffoldMessenger,
            'Failed to load file (Status: ${response.statusCode})');
        return null;
      }
    } catch (e) {
      _showErrorSnackBar(scaffoldMessenger, 'Error loading file: $e');
      return null;
    }
  }

  /// Show PDF preview dialog
  static void _showPdfPreviewDialog(BuildContext context, Uint8List fileBytes) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Container(
          padding: const EdgeInsets.all(10),
          height: 500,
          width: 400,
          child: PdfView(
            controller:
                PdfController(document: PdfDocument.openData(fileBytes)),
          ),
        ),
      ),
    );
  }

  /// Show image preview dialog
  static void _showImagePreviewDialog(
      BuildContext context, Uint8List fileBytes) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Container(
          padding: const EdgeInsets.all(10),
          child: Image.memory(
            fileBytes,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  /// Show error snackbar
  static void _showErrorSnackBar(
      ScaffoldMessengerState scaffoldMessenger, String message) {
    scaffoldMessenger.showSnackBar(SnackBar(content: Text(message)));
  }
}
