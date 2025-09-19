
// ignore_for_file: use_build_context_synchronously

import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:mime/mime.dart';
import 'dart:io' as io;
import 'package:pdfx/pdfx.dart';
import 'package:file_picker/file_picker.dart';

void showFilePreview({
  required BuildContext context,
  required PlatformFile? file,
  required ScaffoldMessengerState scaffoldMessenger,
}) async {
  if (file == null) {
    scaffoldMessenger.showSnackBar(
      const SnackBar(
        content: Text('No file selected to preview.'),
      ),
    );
    return;
  }

  // Read the file as Uint8List for mobile
  Uint8List? fileBytes;
  try {
    final filePath = file.path;
    if (filePath != null) {
      final fileToRead = io.File(filePath);
      fileBytes = await fileToRead.readAsBytes();
    } else {
      scaffoldMessenger.showSnackBar(
        const SnackBar(
          content: Text('File path is null.'),
        ),
      );
      return;
    }
  } catch (e) {
    scaffoldMessenger.showSnackBar(
      SnackBar(
        content: Text('Failed to read file: $e'),
      ),
    );
    return;
  }

  // Detect MIME type
  final mimeType = lookupMimeType(file.path ?? '', headerBytes: fileBytes);

  if (mimeType != null && mimeType == 'application/pdf') {
    openPdfPreview(context, fileBytes);
  } else if (mimeType != null && mimeType.startsWith('image/')) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Container(
            padding: const EdgeInsets.all(10),
            child: Image.memory(
              fileBytes!,
              fit: BoxFit.contain,
            ),
          ),
        );
      },
    );
  } else {
    scaffoldMessenger.showSnackBar(
      const SnackBar(
        content: Text('Unsupported file type.'),
      ),
    );
  }
}

// Function to open and display the PDF using pdfx package
void openPdfPreview(BuildContext context, Uint8List fileBytes) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Container(
          padding: const EdgeInsets.all(10),
          height: 500,
          width: 300,
          child: PdfView(
            controller: PdfController(
              document: PdfDocument.openData(fileBytes),
            ),
          ),
        ),
      );
    },
  );
}
