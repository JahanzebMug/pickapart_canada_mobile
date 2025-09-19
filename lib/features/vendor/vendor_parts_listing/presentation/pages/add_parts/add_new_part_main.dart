// ignore_for_file: library_private_types_in_public_api

import 'dart:math';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/bloc/part_listing_bloc/part_listing_bloc.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/add_parts/part_preview.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/add_parts/vendor_add_prices.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/add_parts/vendor_add_quantity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/add_parts/vendor_select_category_section.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/add_parts/vendor_select_make_model.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/add_parts/vendor_select_year.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/add_parts/vendor_upload_pics.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/add_parts/vendor_upload_qar.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/add_parts/vendor_use_description.dart';

import 'vendor_select_parts.dart';

/// Define the different steps in the add-part flow.
enum AddPartStep {
  selectCategory,
  selectYear,
  selectMake,
  selectPart,
  uploadPartsPic,
  useDescription,
  addRetailWholesalePrice,
  addQuantity,
  uploadQAR,
  listingPreview,
}

class AddNewPartMainPage extends StatefulWidget {
  const AddNewPartMainPage({Key? key}) : super(key: key);

  @override
  _AddNewPartMainPageState createState() => _AddNewPartMainPageState();
}

class _AddNewPartMainPageState extends State<AddNewPartMainPage> {
  AddPartStep _currentStep = AddPartStep.selectCategory;

  late String _uniqueStockId;

  void _goToNextStep() {
    setState(() {
      if (_currentStep.index < AddPartStep.listingPreview.index) {
        _currentStep = AddPartStep.values[_currentStep.index + 1];
      }
    });
  }

  void _goToPreviousStep() {
    setState(() {
      if (_currentStep.index > 0) {
        _currentStep = AddPartStep.values[_currentStep.index - 1];
      }
    });
  }

  String generateUniqueStockId() {
    final random = Random();
    final number = random.nextInt(900000) + 100000;
    return 'PPA$number';
  }

  Widget _buildPartWidget() {
    switch (_currentStep) {
      case AddPartStep.selectCategory:
        return VendorSelectCategorySection(
          onNext: _goToNextStep,
        );
      case AddPartStep.selectYear:
        return Expanded(
          child: VendorSelectYearsSection(
            onNext: _goToNextStep,
            onBack: _goToPreviousStep,
          ),
        );
      case AddPartStep.selectMake:
        return Expanded(
          child: VendorSelectMakeSection(
            onNext: _goToNextStep,
            onBack: _goToPreviousStep,
          ),
        );
      case AddPartStep.selectPart:
        return Expanded(
          child: VendorPartAndSubartSelection(
            onNext: _goToNextStep,
            onBack: _goToPreviousStep,
          ),
        );
      case AddPartStep.uploadPartsPic:
        return Expanded(
          child: VendorUplaodPartsImages(
            onNext: _goToNextStep,
            onBack: _goToPreviousStep,
          ),
        );
      case AddPartStep.useDescription:
        return Expanded(
          child: VendorUsePartDescription(
            onNext: _goToNextStep,
            onBack: _goToPreviousStep,
          ),
        );
      case AddPartStep.addRetailWholesalePrice:
        return Expanded(
          child: VendorAddPricesSection(
            onNext: _goToNextStep,
            onBack: _goToPreviousStep,
          ),
        );
      case AddPartStep.addQuantity:
        return Expanded(
          child: VendorAddQuantity(
            onNext: _goToNextStep,
            onBack: _goToPreviousStep,
          ),
        );
      case AddPartStep.uploadQAR:
        return Expanded(
          child: VendorUploadQAR(
            onNext: _goToNextStep,
            onBack: _goToPreviousStep,
          ),
        );
      case AddPartStep.listingPreview:
        return Expanded(
          child: VendorPartPreview(
            onBack: _goToPreviousStep,
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  void initState() {
    _uniqueStockId = generateUniqueStockId();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //  int stepIndex = _currentStep.index;

    return SafeArea(
      child: Scaffold(
          body: Padding(
        padding: AppSpacing.paddingH10V20,
        child: Container(
          width: double.infinity,
          decoration:
              customContainerDecoration(color: Colors.white, borderRadius: 12),
          child: BlocConsumer<PartListingBloc, PartListingState>(
            listener: (context, state) {
              if (state is AddPartsError) {
                showMessageDialog(context, state.message, isError: true);
                _uniqueStockId = generateUniqueStockId();
              }

              if (state is AddPartsImagesError) {
                showMessageDialog(context, state.message, isError: true);
              } else if (state is AddPartsLoaded) {
                if (state.addPartEntity.status == "success") {
                  final partsImages = List<PlatformFile>.from(
                      VendorSessionController().partsimages);

                  if (VendorSessionController().selectedQARPdf != null) {
                    partsImages.add(VendorSessionController().selectedQARPdf!);
                  }
                  context.read<PartListingBloc>().add(
                        AddPartsImagesEventEvent(
                            images: partsImages,
                            partId: state.addPartEntity.data.partId),
                      );
                }
              } else if (state is AddPartsImagesLoaded ||
                  state is AddPartsLoaded) {

                showMessageDialog(context, "Part Added Successfully");

                setState(() {
                  _currentStep = AddPartStep.selectCategory;
                });

                _uniqueStockId = generateUniqueStockId();
              }
            },
            builder: (context, state) {
              final isLoading =
                  state is AddPartsLoading || state is AddPartsImagesLoading;
              return Padding(
                padding: AppSpacing.paddingH20V20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _uniqueStockId,
                      style: AppTextStyle.titleMedium,
                    ),
                    AppSpacing.height2,
                    Text(
                      "Unique Number",
                      style: AppTextStyle.labelMediumGrey14,
                    ),
                    AppSpacing.height20,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CustomButton(
                          text: "Save Draft",
                          onPressed: () {
                            // Implement draft saving logic here
                          },
                          backgroundColor: white,
                          borderColor: appTheme,
                          textStyle: AppTextStyle.labelMediumGrey14,
                          height: 30,
                        ),
                        AppSpacing.width20,
                        CustomButton(
                          isLoading: isLoading,
                          height: 30,
                          text: "Publish",
                          onPressed: () {
                            String vendorId =
                                VendorSessionController().vandorId;

                            final addPartsEvent = AddPartsEvent(
                                vendId: vendorId,
                                subVenId: " ",
                                inveId: VendorSessionController()
                                    .selectedCategoryId,
                                makeId: VendorSessionController().makeId,
                                modelId: VendorSessionController().modelId,
                                catId: VendorSessionController().selectedPartID,
                                subCatId:
                                    VendorSessionController().selectedSubartID,
                                year: VendorSessionController().selectedYear,
                                description: VendorSessionController()
                                    .defaultDescription,
                                salePrice:
                                    VendorSessionController().wholeSalePrice,
                                retailPrice:
                                    VendorSessionController().retialPrice,
                                quantit: VendorSessionController().quantity,
                                stockId: _uniqueStockId);
                            _currentStep == AddPartStep.listingPreview
                                ? context
                                    .read<PartListingBloc>()
                                    .add(addPartsEvent)
                                : null;
                          },
                          backgroundColor:
                              _currentStep == AddPartStep.listingPreview
                                  ? primaryColor
                                  : appTheme,
                          borderColor:
                              _currentStep == AddPartStep.listingPreview
                                  ? primaryColor
                                  : appTheme,
                          textStyle: AppTextStyle.labelMediumGrey14
                              .copyWith(color: white),
                        ),
                      ],
                    ),
                    Padding(
                      padding: AppSpacing.paddingV20,
                      child: Divider(
                        color: Colors.grey[400],
                      ),
                    ),

                    AppSpacing.height20,
                    Text(
                      "1 of 4 steps completed",
                      style: AppTextStyle.labelMediumGrey14,
                    ),
                    AppSpacing.height10,
                    // CustomHorizontalStepper(
                    //   currentStep: stepIndex,
                    // ),
                    // AppSpacing.height20,
                    _buildPartWidget(), // Render the widget for the current step.
                  ],
                ),
              );
            },
          ),
        ),
      )),
    );
  }
}
