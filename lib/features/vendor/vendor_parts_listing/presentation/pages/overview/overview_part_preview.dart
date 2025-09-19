// ignore_for_file: must_be_immutable, unused_field, use_build_context_synchronously

import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/helper/file_preview/file_preview_dia.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/shared/vendor_all_parts_entity.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OverViewPartPreview extends StatefulWidget {
  final PartEntity part;

  const OverViewPartPreview({
    super.key,
    required this.part,
  });

  @override
  State<OverViewPartPreview> createState() => _OverViewPartPreviewState();
}

class _OverViewPartPreviewState extends State<OverViewPartPreview> {
  late final PartEntity selectedPart = widget.part;

  String accID = MainBoxMixin.mainBox?.get(MainBoxKeys.accId.name) ?? "";
  bool isLoggedIn =
      MainBoxMixin.mainBox?.get(MainBoxKeys.isLogin.name) ?? false;
  bool _isChecked = false;
  late PageController _pageController;
  int _selectedImageIndex = 0;

  final TextEditingController _descriptionController = TextEditingController();

  // Allowlist of real image extensions (filters out PDFs/others)
  static const List<String> _imageExts = [
    '.jpg',
    '.jpeg',
    '.png',
    '.gif',
    '.webp',
    '.bmp',
    '.heic'
  ];

  // Only real images (non-PDF) will be shown in preview & thumbs
  List<PartImageEntity> get nonPdfImages => selectedPart.image.where((img) {
        final p = img.filePath.toLowerCase();
        return _imageExts.any((ext) => p.endsWith(ext));
      }).toList();

  /// Formats year data:
  /// - JSON string like `[{"year1":2025},{"year2":2024}]` → "2025, 2024"
  /// - List of maps/values → "2025, 2024"
  String formatYearData(dynamic yearData) {
    List<dynamic> values = [];

    if (yearData is String) {
      try {
        final decoded = jsonDecode(yearData);
        if (decoded is List) {
          values = decoded;
        } else {
          return yearData;
        }
      } catch (_) {
        return yearData;
      }
    } else if (yearData is List) {
      values = yearData;
    } else {
      return yearData.toString();
    }

    final formatted = values
        .map((item) {
          if (item is Map && item.values.isNotEmpty) {
            return item.values.first.toString();
          }
          return item.toString();
        })
        .where((s) => s.isNotEmpty)
        .join(", ");

    return formatted;
  }

  @override
  void initState() {
    _pageController = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String formattedYear = formatYearData(selectedPart.year);
    String? accountType = MainBoxMixin.mainBox?.get(MainBoxKeys.type.name);

    return BaseLayout(
      isSingleChildScrollView: true,
      hasAppBar: true,
      isHomePAge: true,
      topColor: white,
      bottomColor: white,
      onBackPress: () => Navigator.pop(context),
      child: Padding(
        padding: AppSpacing.paddingH10V10,
        child: Container(
          decoration: customContainerDecoration(
            borderColor: primaryColor,
            borderRadius: 6,
          ),
          child: Padding(
            padding: AppSpacing.paddingH20V20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back row
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Image.asset(
                        AppImages.singleBackBtn,
                        height: 20,
                        width: 20,
                        color: blackTextColor,
                      ),
                    ),
                    Text(
                      "Back",
                      style: AppTextStyle.labelSmall
                          .copyWith(color: blackTextColor),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                AppSpacing.height20,

                // Car Info
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.directions_car, color: black),
                    AppSpacing.width20,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "$formattedYear, ${selectedPart.inventory.inveClass}",
                            style: AppTextStyle.labelSmall,
                          ),
                          AppSpacing.height10,
                          Text(
                            selectedPart.partName.name,
                            style: AppTextStyle.montserratSemi400Black12,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const Padding(
                  padding: AppSpacing.paddingV12,
                  child: Divider(color: black),
                ),

                // Stock & Quantity
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.description, color: black),
                    AppSpacing.width20,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text("Stock ID :", style: AppTextStyle.labelSmall),
                            AppSpacing.width10,
                            Text(selectedPart.stockId,
                                style: AppTextStyle.labelSmall),
                          ],
                        ),
                        AppSpacing.height10,
                        Row(
                          children: [
                            Text("Quantity Available :",
                                style: AppTextStyle.montserratSemi400Black12),
                            AppSpacing.width10,
                            Text(selectedPart.quantity,
                                style: AppTextStyle.montserratSemi400Black12),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),

                const Padding(
                  padding: AppSpacing.paddingV12,
                  child: Divider(color: black),
                ),

                // Inventory & Description
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.local_fire_department, color: black),
                    AppSpacing.width20,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(selectedPart.inventory.inveClass,
                              style: AppTextStyle.labelSmall),
                          AppSpacing.height10,
                          Text(
                            selectedPart.description,
                            style: AppTextStyle.montserratSemi400Black12,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                AppSpacing.height20,

                // Image Section (only non-PDF images; cached)
                _buildImagePreviewSection(),

                AppSpacing.height20,

                // Price Section
                _buildPriceSection(accountType),

                const Padding(
                  padding: AppSpacing.paddingV12,
                  child: Divider(color: appTheme),
                ),

                // PDF Checkbox (safe if none)
                _buildQualityReportCheckbox(),

                const Padding(
                  padding: AppSpacing.paddingV12,
                  child: Divider(color: appTheme),
                ),

                // Vendor Info
                _buildVendorInfo(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ======= Helpers =======

  Widget _buildImagePreviewSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 230,
          width: double.infinity,
          decoration: customContainerDecoration(
            borderColor: primaryColor,
            borderRadius: 6,
          ),
          child: PageView.builder(
            controller: _pageController,
            itemCount: nonPdfImages.isNotEmpty ? nonPdfImages.length : 1,
            onPageChanged: (index) {
              setState(() => _selectedImageIndex = index);
            },
            itemBuilder: (context, index) {
              if (nonPdfImages.isEmpty) {
                return Center(
                  child: Image.asset(
                    AppImages.uploadUserImage,
                    height: 80,
                    width: 80,
                    fit: BoxFit.contain,
                  ),
                );
              }
              final url = nonPdfImages[index].filePath;
              return ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: CachedNetworkImage(
                  imageUrl: url,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  placeholder: (context, _) => const Center(
                    child: SizedBox(
                      width: 28,
                      height: 28,
                      child: SpinKitCircle(color: primaryColor),
                    ),
                  ),
                  errorWidget: (context, _, __) => Center(
                    child: Image.asset(
                      AppImages.uploadUserImage,
                      height: 80,
                      width: 80,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        if (nonPdfImages.isNotEmpty && _pageController.hasClients)
          Center(
            child: SmoothPageIndicator(
              controller: _pageController,
              count: nonPdfImages.length,
              effect: ExpandingDotsEffect(
                activeDotColor: primaryColor,
                dotColor: Colors.grey.shade300,
                dotHeight: 6,
                dotWidth: 6,
              ),
            ),
          ),
        AppSpacing.height20,
        Wrap(
          spacing: 6,
          runSpacing: 4,
          children: List.generate(nonPdfImages.length, (index) {
            final image = nonPdfImages[index];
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
                    color: _selectedImageIndex == index
                        ? primaryColor
                        : Colors.grey.shade300,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: CachedNetworkImage(
                    imageUrl: image.filePath,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                    placeholder: (context, _) => const SizedBox(
                      width: 18,
                      height: 18,
                      child: Center(
                        child: SpinKitCircle(color: primaryColor),
                      ),
                    ),
                    errorWidget: (context, _, __) => Icon(
                      Icons.broken_image,
                      size: 18,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildPriceSection(String? accountType) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Price :", style: AppTextStyle.inter500W14),
        AppSpacing.height10,
        Container(
          height: 40,
          width: double.infinity,
          decoration: customContainerDecoration(color: lightGreen),
          child: Center(
            child: Text(
              "C\$ ${selectedPart.retailPrice.isEmpty ? "NA" : selectedPart.retailPrice}",
              style: AppTextStyle.labelMediumGreen16,
            ),
          ),
        ),
        if (accountType != AccountTypes.str && accountType != null) ...[
          AppSpacing.height10,
          Text("Wholesale Price :", style: AppTextStyle.inter500W14),
          AppSpacing.height10,
          Container(
            height: 40,
            width: double.infinity,
            decoration: customContainerDecoration(color: lightGreen),
            child: Center(
              child: Text(
                "C\$ ${selectedPart.salePrice.isEmpty ? "NA" : selectedPart.salePrice}",
                style: AppTextStyle.labelMediumGreen16,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildQualityReportCheckbox() {
    return Row(
      children: [
        Checkbox(
          checkColor: white,
          activeColor: Colors.blue,
          value: _isChecked,
          onChanged: (bool? value) async {
            setState(() => _isChecked = value ?? false);
            if (_isChecked) {
              final int idx = selectedPart.image.indexWhere((image) {
                final lowerPath = (image.filePath).toLowerCase();
                final lowerName = (image.fileName).toLowerCase();
                return lowerPath.endsWith('.pdf') &&
                    lowerName.startsWith('q_&_a_');
              });

              if (idx == -1) {
                _isChecked = false;
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content:
                          Text('No quality report (Q_&_A_*.pdf) attached.'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }
                setState(() {});
                return;
              }

              final pdf =
                  selectedPart.image[idx]; // correct type (PartImageModel)
              await FilePreviewServiceDia.previewFile(
                context: context,
                fileUrl: pdf.filePath,
                scaffoldMessenger: ScaffoldMessenger.of(context),
              );
            }
          },
        ),
        Text(
          "View Quality Assurance Report",
          style: AppTextStyle.inter500W14.copyWith(color: Colors.blue),
        ),
      ],
    );
  }

  Widget _buildVendorInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text("Dealer :", style: AppTextStyle.labelSmall),
            Expanded(
              child: Text(
                selectedPart.vendor.businessName,
                style: AppTextStyle.labelSmall,
              ),
            ),
          ],
        ),
        AppSpacing.height10,
        Text(selectedPart.vendor.officialEmail,
            style: AppTextStyle.inter500W14),
        AppSpacing.height10,
        Row(
          children: [
            const Icon(Icons.call, color: black),
            AppSpacing.width10,
            Expanded(
              child: Text(
                selectedPart.vendor.officialPhone,
                style: AppTextStyle.inter500W14,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
