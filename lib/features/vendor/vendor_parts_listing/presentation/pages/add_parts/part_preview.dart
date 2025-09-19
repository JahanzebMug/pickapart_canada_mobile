import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class VendorPartPreview extends StatefulWidget {
  final VoidCallback onBack;

  const VendorPartPreview({
    Key? key,
    required this.onBack,
  }) : super(key: key);

  @override
  State<VendorPartPreview> createState() => _VendorPartPreviewState();
}

class _VendorPartPreviewState extends State<VendorPartPreview> {
  bool _isChecked = false;
  final TextEditingController _descriptionController = TextEditingController();

  int _selectedImageIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _isChecked = VendorSessionController().selectedQARPdf != null;
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final partsImages = VendorSessionController().partsimages;

    return Container(
      decoration:
          customContainerDecoration(borderColor: primaryColor, borderRadius: 6),
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: AppSpacing.paddingV20,
                child: CustomButton(
                  text: "Back",
                  onPressed: widget.onBack,
                  backgroundColor: dargrey.withOpacity(0.3),
                  borderColor: transparent,
                  textStyle: AppTextStyle.bodyLargeBlack500,
                  borderRadius: 6,
                ),
              ),
              _buildSectionTitle("Product Information"),
              const Padding(
                padding: AppSpacing.paddingV20,
                child: Divider(color: blackTextColor),
              ),
              _buildProductDetailsSection(partsImages),
              const Padding(
                padding: AppSpacing.paddingV20,
                child: Divider(color: lightBlue),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTextStyle.inter500W14,
    );
  }

  Widget _buildSectionTitleOther(String title) {
    return Text(
      title,
      style: AppTextStyle.inter500W14,
    );
  }

  Widget _buildProductDetailsSection(List partsImages) {
    final hasImages = partsImages.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              height: 230,
              decoration: customContainerDecoration(
                borderColor: primaryColor,
                borderRadius: 6,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: hasImages
                    ? PageView.builder(
                        controller: _pageController,
                        itemCount: partsImages.length,
                        onPageChanged: (index) {
                          setState(() {
                            _selectedImageIndex = index;
                          });
                        },
                        itemBuilder: (context, index) {
                          final image = partsImages[index];
                          return kIsWeb && image.bytes != null
                              ? Image.memory(image.bytes!, fit: BoxFit.cover)
                              : image.path != null
                                  ? Image.file(File(image.path!),
                                      fit: BoxFit.cover)
                                  : Image.asset(AppImages.uploadUserImage);
                        },
                      )
                    : Image.asset(AppImages.uploadUserImage),
              ),
            ),
            const SizedBox(height: 20),
            if (hasImages)
              SmoothPageIndicator(
                controller: _pageController,
                count: partsImages.length,
                effect: ExpandingDotsEffect(
                  activeDotColor: primaryColor,
                  dotColor: Colors.grey.shade300,
                  dotHeight: 6,
                  dotWidth: 6,
                ),
              ),
            const SizedBox(height: 20),
            _buildVideoAndLocationSection(partsImages),
          ],
        ),
        AppSpacing.height20,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
                "${VendorSessionController().make} ${VendorSessionController().model} ${VendorSessionController().selectedPart} ${VendorSessionController().selectedSubPart}",
                style: AppTextStyle.montserratSemiBold13Reg
                    .copyWith(fontSize: 20)),
            AppSpacing.height20,
            Text("Wholesale Price",
                style: AppTextStyle.montserratSemiBold13Reg),
            AppSpacing.height10,
            Container(
              height: 40,
              width: double.infinity,
              decoration: customContainerDecoration(color: lightGreen),
              child: Center(
                child: Text(
                    "C\$ ${VendorSessionController().wholeSalePrice.isEmpty ? "NA" : VendorSessionController().wholeSalePrice}",
                    style: AppTextStyle.montserratSemiBold13Reg
                        .copyWith(fontSize: 20, color: primaryColor)),
              ),
            ),
            AppSpacing.height10,
            Text("Retail Price", style: AppTextStyle.montserratSemiBold13Reg),
            AppSpacing.height10,
            Container(
              height: 40,
              width: double.infinity,
              decoration: customContainerDecoration(color: lightGreen),
              child: Center(
                child: Text(
                    "C\$ ${VendorSessionController().retialPrice.isEmpty ? "NA" : VendorSessionController().retialPrice}",
                    style: AppTextStyle.montserratSemiBold13Reg
                        .copyWith(fontSize: 20, color: primaryColor)),
              ),
            ),
            AppSpacing.height20,
            Text("Document Quality Assurance",
                style: AppTextStyle.montserratSemiBold13Reg
                    .copyWith(fontSize: 14)),
            AppSpacing.height10,
            Row(
              children: [
                Checkbox(
                  checkColor: white,
                  activeColor: Colors.blue,
                  value: _isChecked,
                  onChanged: (bool? value) {
                    setState(() {
                      _isChecked = value ?? false;
                    });
                  },
                ),
                Text(
                  "View Quality Assurance Report",
                  style: AppTextStyle.labelMediumGrey14.copyWith(
                      color: _isChecked == false ? appTheme : Colors.blue,
                      fontSize: 11),
                ),
              ],
            ),
            AppSpacing.height20,
            Text("Part Description",
                style: AppTextStyle.montserratSemiBold13Reg
                    .copyWith(fontSize: 14)),
            AppSpacing.height20,
            Container(
              decoration: customContainerDecoration(
                  borderColor: appTheme, borderRadius: 6),
              child: Padding(
                padding: AppSpacing.paddingH20V20,
                child: Text(
                  VendorSessionController().defaultDescription,
                  style: AppTextStyle.labelMediumGrey14,
                ),
              ),
            )
          ],
        ),
      ],
    );
  }

  Widget _buildVideoAndLocationSection(List partsImages) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitleOther("Checkout Product Images"),
              const SizedBox(height: 10),
              SizedBox(
                width: 300,
                child: Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: List.generate(partsImages.length, (index) {
                    final image = partsImages[index];
                    final isSelected = _selectedImageIndex == index;
                    return GestureDetector(
                      onTap: () {
                        _pageController.animateToPage(
                          index,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: isSelected
                                ? primaryColor
                                : Colors.grey.shade300,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: kIsWeb && image.bytes != null
                              ? Image.memory(
                                  image.bytes!,
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                )
                              : image.path != null
                                  ? Image.file(
                                      File(image.path!),
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.cover,
                                    )
                                  : Image.asset(
                                      AppImages.defaultImage,
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.cover,
                                    ),
                        ),
                      ),
                    );
                  }),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
