// ignore_for_file: use_build_context_synchronously

import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/services/part_image_picker_helper.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';

class VendorUplaodPartsImages extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const VendorUplaodPartsImages({
    Key? key,
    required this.onNext,
    required this.onBack,
  }) : super(key: key);

  @override
  State<VendorUplaodPartsImages> createState() =>
      _VendorUplaodPartsImagesState();
}

class _VendorUplaodPartsImagesState extends State<VendorUplaodPartsImages> {
  List<PlatformFile> images = [];

  Future<void> _showPickOptionsDialog() async {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(
                "Pick from Gallery",
                style: AppTextStyle.bodyLargeBlack500,
              ),
              onTap: () {
                Navigator.pop(context);
                _pickImagesFromGallery();
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: Text(
                "Take a Photo",
                style: AppTextStyle.bodyLargeBlack500,
              ),
              onTap: () {
                Navigator.pop(context);
                _pickImageFromCamera();
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImagesFromGallery() async {
    final newImages = await ImageFilePickerHelper.pickImagesFromGallery(
      currentCount: images.length,
      maxImages: 10,
      namePrefix: 'Part_img', // optional
    );

    if (newImages.isEmpty && images.length >= 10) {
      showMessageDialog(context, "Maximum of 10 images allowed.",
          isWarning: true);
      return;
    }

    setState(() {
      images.addAll(newImages);
    });
  }

  // Future<void> _pickImagesFromGallery() async {
  //   if (images.length >= 10) {
  //     showMessageDialog(context, "Maximum of 10 images allowed.",
  //         isWarning: true);
  //     return;
  //   }

  //   FilePickerResult? result = await FilePicker.platform.pickFiles(
  //     type: FileType.custom,
  //     allowedExtensions: [
  //       'jpg',
  //       'jpeg',
  //       'png',
  //       'gif',
  //       'webp'
  //     ], // ✅ Allowed only image types
  //     allowMultiple: true,
  //     withData: true,
  //   );

  //   if (result != null) {
  //     // Additional safety check (in case of platform bypass)
  //     List<PlatformFile> validImages = result.files.where((file) {
  //       final ext = file.extension?.toLowerCase();
  //       return ['jpg', 'jpeg', 'png', 'gif', 'webp'].contains(ext);
  //     }).toList();

  //     if (validImages.isEmpty) {
  //       showMessageDialog(context, "Only valid image files are allowed.",
  //           isWarning: true);
  //       return;
  //     }

  //     int availableSlots = 10 - images.length;
  //     List<PlatformFile> pickedFiles =
  //         validImages.take(availableSlots).toList();

  //     setState(() {
  //       images.addAll(pickedFiles);
  //     });
  //   }
  // }

  // Future<void> _pickImageFromCamera() async {
  //   if (images.length >= 10) {
  //     showMessageDialog(context, "Maximum of 10 images allowed.",
  //         isWarning: true);
  //     return;
  //   }

  //   final XFile? pickedImage =
  //       await _picker.pickImage(source: ImageSource.camera);
  //   if (pickedImage != null) {
  //     final file = File(pickedImage.path);
  //     final fileBytes = await file.readAsBytes();

  //     setState(() {
  //       images.add(PlatformFile(
  //         name: pickedImage.name,
  //         path: pickedImage.path,
  //         bytes: fileBytes,
  //         size: fileBytes.length,
  //       ));
  //     });
  //   }
  // }

  Future<void> _pickImageFromCamera() async {
    final newImage = await ImageFilePickerHelper.pickImageFromCamera(
      currentCount: images.length,
      maxImages: 10,
      namePrefix: 'Part_img', // optional
    );

    if (newImage == null) {
      if (images.length >= 10) {
        showMessageDialog(context, "Maximum of 10 images allowed.",
            isWarning: true);
      }
      return;
    }

    setState(() {
      images.add(newImage);
    });
  }

  Widget _buildImageItem(PlatformFile file) {
    return Container(
      height: 120,
      width: 120,
      decoration: customContainerDecoration(
        color: white,
        borderColor: primaryColor,
        borderRadius: 6,
      ),
      child: file.bytes != null
          ? Image.memory(
              file.bytes!,
              fit: BoxFit.cover,
            )
          : file.path != null
              ? Image.file(
                  File(file.path!),
                  fit: BoxFit.cover,
                )
              : const SizedBox(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: customContainerDecoration(
        color: white,
        borderRadius: 12,
        borderColor: primaryColor,
      ),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Buttons
          Padding(
            padding: AppSpacing.paddingH20V20,
            child: Row(
              children: [
                CustomButton(
                  text: "Back",
                  onPressed: widget.onBack,
                  backgroundColor: dargrey.withOpacity(0.3),
                  borderColor: Colors.transparent,
                  textStyle: AppTextStyle.bodyLargeBlack500,
                  borderRadius: 6,
                ),
                const Spacer(),
                CustomButton(
                  text: "Continue",
                  onPressed: () {
                    if (images.isNotEmpty) {
                      VendorSessionController().partsimages = images;
                      widget.onNext();
                    }
                  },
                  backgroundColor: images.isNotEmpty
                      ? primaryColor
                      : mintGreen.withOpacity(0.2),
                  borderColor: images.isNotEmpty ? primaryColor : mintGreen,
                  textStyle: AppTextStyle.bodyLargeBlack500.copyWith(
                    color: images.isNotEmpty ? white : mintGreen,
                  ),
                  icon: Icons.arrow_forward_ios,
                  borderRadius: 6,
                  iconSize: 15,
                  iconColor: images.isNotEmpty ? white : mintGreen,
                ),
              ],
            ),
          ),

          AppSpacing.height20,

          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    GestureDetector(
                      onTap: _showPickOptionsDialog,
                      child: Container(
                        height: 120,
                        width: 120,
                        decoration: customContainerDecoration(
                          color: white,
                          borderColor: primaryColor,
                          borderRadius: 6,
                        ),
                        child: Center(
                          child: Image.asset(AppImages.uploadImages),
                        ),
                      ),
                    ),
                    ...images.map((file) => _buildImageItem(file)).toList(),
                  ],
                ),
              ),
            ),
          ),

          AppSpacing.height20,

          Padding(
            padding: AppSpacing.paddingH20V20,
            child: Center(
              child: Text(
                "Note: You can upload 10 photos for your listed product",
                style: AppTextStyle.bodyLargeBlack500.copyWith(
                  color: darkred,
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
