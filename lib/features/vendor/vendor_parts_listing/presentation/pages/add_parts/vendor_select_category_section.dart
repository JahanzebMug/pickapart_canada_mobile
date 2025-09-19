// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/bloc/part_listing_bloc/part_listing_bloc.dart';

class VendorSelectCategorySection extends StatefulWidget {
  final VoidCallback onNext;
  const VendorSelectCategorySection({Key? key, required this.onNext})
      : super(key: key);

  @override
  _VendorSelectCategorySectionState createState() =>
      _VendorSelectCategorySectionState();
}

class _VendorSelectCategorySectionState
    extends State<VendorSelectCategorySection> {
  String vendorId = VendorSessionController().vandorId;
  //MainBoxMixin.mainBox?.get(MainBoxKeys.vendorId.name) ?? "";
  String? selectedCategory;

  @override
  void initState() {
    super.initState();

    context.read<PartListingBloc>().add(
          FetchInventoryCategoryEvent(vendorID: vendorId),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        width: double.infinity,
        decoration: customContainerDecoration(
            color: white, borderRadius: 12, borderColor: primaryColor),
        child: Padding(
          padding: AppSpacing.paddingH20V20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CustomButton(
                    text: "Back",
                    onPressed: () {
                      context.pop(true);
                    },
                    backgroundColor: dargrey.withOpacity(0.3),
                    borderColor: Colors.transparent,
                    textStyle: AppTextStyle.bodyLargeBlack500,
                    borderRadius: 6,
                  ),
                  const Spacer(),
                  CustomButton(
                    text: "Next",
                    onPressed: () {
                      if (selectedCategory != null) {
                        VendorSessionController().selectedCategory =
                            selectedCategory!;
                        widget.onNext();
                      }
                    },
                    backgroundColor: selectedCategory == null
                        ? mintGreen.withOpacity(0.2)
                        : primaryColor,
                    borderColor:
                        selectedCategory == null ? mintGreen : primaryColor,
                    textStyle: AppTextStyle.displayRegular1.copyWith(
                      color: selectedCategory == null ? mintGreen : white,
                    ),
                    icon: Icons.arrow_forward_ios,
                    iconSize: 15,
                    borderRadius: 6,
                    iconColor: selectedCategory == null ? mintGreen : white,
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Divider(color: lightGray),
              ),
              BlocConsumer<PartListingBloc, PartListingState>(
                listener: (context, state) {
                  if (state is InventoryCategoryError) {
                    showMessageDialog(context, state.message, isError: true);
                  }
                },
                builder: (context, state) {
                  if (state is InventoryCategoryLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: primaryColor,
                      ),
                    );
                  } else if (state is InventoryCategoryError) {
                    return Center(child: Text(state.message));
                  } else if (state is InventoryCategoryLoaded) {
                    final categories = state.inventoryCategoryRes.data;
                    return SizedBox(
                      height: 200,
                      width: double.infinity,
                      child: ListView.builder(
                        itemCount: categories.length,
                        itemBuilder: (context, index) {
                          final categoryData = categories[index];
                          final category = categoryData.inveClass;
                          final isSelected = selectedCategory == category;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedCategory = category;
                                VendorSessionController().selectedCategory =
                                    category;

                                VendorSessionController().selectedCategoryId =
                                    categoryData.inveId;
                              });

                              debugPrint(
                                  "SELECTED CATEGORY IS  ${VendorSessionController().selectedCategory}");

                              debugPrint(
                                  "SELECTED CATEGORY ID IS  ${VendorSessionController().selectedCategoryId}");
                            },
                            child: Container(
                              margin: const EdgeInsets.only(top: 10),
                              width: double.infinity,
                              decoration: customContainerDecoration(
                                color: lightGray,
                                borderRadius: 6,
                                borderColor: isSelected
                                    ? primaryColor.withOpacity(0.4)
                                    : lightBlue,
                              ),
                              child: Padding(
                                padding: AppSpacing.paddingH10V15,
                                child: Row(
                                  children: [
                                    Image.asset(
                                      isSelected
                                          ? AppImages.checkgreen
                                          : AppImages.check,
                                      height: 20,
                                      width: 20,
                                    ),
                                    AppSpacing.width20,
                                    Text(
                                      category,
                                      style: AppTextStyle.bodyLargeBlack500,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  } else {
                    return Container();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
