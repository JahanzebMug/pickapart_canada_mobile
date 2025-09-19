import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/services/part_image_picker_helper.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:file_picker/file_picker.dart';
import 'package:dotted_border/dotted_border.dart';

class VendorUploadQAR extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const VendorUploadQAR({Key? key, required this.onNext, required this.onBack})
      : super(key: key);

  @override
  State<VendorUploadQAR> createState() => _VendorUploadQARState();
}

class _VendorUploadQARState extends State<VendorUploadQAR> {
  TextEditingController quantityController = TextEditingController();
  PlatformFile? _selectedFile;

  Future<void> _pickFile() async {
    final pdf = await ImageFilePickerHelper.pickPdfFile(
      namePrefix: 'Q_&_A', // as requested
    );

    if (pdf == null) return;

    setState(() {
      _selectedFile = pdf;
      VendorSessionController().selectedQARPdf = pdf;
    });
  }

  // Future<void> _pickFile() async {
  //   FilePickerResult? result = await FilePicker.platform.pickFiles(
  //     type: FileType.custom,
  //     allowedExtensions: ['pdf'],
  //   );
  //   if (result != null && result.files.isNotEmpty) {
  //     setState(() {
  //       _selectedFile = result.files.first;
  //       VendorSessionController().selectedQARPdf = result.files.first;
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: customContainerDecoration(
          color: white, borderRadius: 12, borderColor: primaryColor),
      width: double.infinity,
      child: SingleChildScrollView(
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
                    onPressed: () {
                      widget.onBack();
                    },
                    backgroundColor: dargrey.withOpacity(0.3),
                    borderColor: Colors.transparent,
                    textStyle: AppTextStyle.bodyLargeBlack500,
                    borderRadius: 6,
                  ),
                  const Spacer(),
                  CustomButton(
                    text: "Continue",
                    onPressed: () {
                      widget.onNext();
                      // context.read<VendorDashboardBloc>().add(
                      //       const NextAddPartStepEvent(
                      //         currentStep: AddPartStep.uploadQAR,
                      //       ),
                      //     );
                    },
                    backgroundColor: primaryColor,
                    borderColor: primaryColor,
                    textStyle:
                        AppTextStyle.bodyLargeBlack500.copyWith(color: white),
                    icon: Icons.arrow_forward_ios,
                    borderRadius: 6,
                    iconSize: 15,
                    iconColor: white,
                  ),
                ],
              ),
            ),

            Padding(
              padding: AppSpacing.paddingH20,
              child: DottedBorder(
                dashPattern: const [8, 4],
                color: Colors.grey,
                borderType: BorderType.RRect,
                radius: const Radius.circular(12),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        AppImages.upFile,
                        height: 60,
                        width: 60,
                      ),
                      AppSpacing.height20,
                      Text(
                        "Choose a file or drag & drop it here.",
                        style: AppTextStyle.bodyLargeBlack500,
                      ),
                      AppSpacing.height10,
                      Text(
                        "PDF formats, up to 5MB",
                        style: AppTextStyle.labelMediumGrey14,
                      ),
                      AppSpacing.height20,
                      CustomButton(
                        text: "Browse File",
                        onPressed: _pickFile,
                        backgroundColor: white,
                        borderColor: appTheme,
                        textStyle: AppTextStyle.bodyLargeBlack500,
                        borderRadius: 6,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Display selected file details if a file has been chosen
            if (_selectedFile != null) ...[
              const SizedBox(height: 12),
              Padding(
                padding: AppSpacing.paddingH8,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: lightBlue,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: AppSpacing.paddingH8,
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              AppImages.uploadPdf,
                              height: 40,
                              width: 40,
                            ),
                            AppSpacing.width10,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(_selectedFile!.name,
                                      style: AppTextStyle.bodyLargeBlack500),
                                  AppSpacing.height10,
                                  Row(
                                    children: [
                                      Text(
                                          "${(_selectedFile!.size / 1024).toStringAsFixed(2)} KB)",
                                          style:
                                              AppTextStyle.bodyLargeBlack500),
                                      AppSpacing.width10,
                                      Image.asset(
                                        AppImages.tickgreen,
                                        height: 20,
                                        width: 20,
                                      ),
                                      AppSpacing.width10,
                                      Text("Completed",
                                          style:
                                              AppTextStyle.bodyLargeBlack500),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: Container(
                            decoration: customContainerDecoration(
                                color: primaryColor, borderRadius: 6),
                            child: IconButton(
                              onPressed: () {
                                setState(() {
                                  _selectedFile = null;
                                });
                              },
                              icon: Image.asset(
                                AppImages.deletePdf,
                                height: 30,
                                width: 30,
                                color: white,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],

            Padding(
              padding: AppSpacing.paddingV20,
              child: Center(
                child: Text(
                  "Note: Only business accounts will be able to see both prices, Non businesses will only see the “Retail Price",
                  style: AppTextStyle.bodyLargeBlack500.copyWith(
                      color: darkred,
                      fontWeight: FontWeight.normal,
                      fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
