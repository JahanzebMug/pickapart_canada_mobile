import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/vehicle_parts_entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/bloc/part_listing_bloc/part_listing_bloc.dart';

class VendorPartAndSubartSelection extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;

  const VendorPartAndSubartSelection({
    Key? key,
    required this.onBack,
    required this.onNext,
  }) : super(key: key);

  @override
  State<VendorPartAndSubartSelection> createState() =>
      _VendorPartAndSubartSelectionState();
}

class _VendorPartAndSubartSelectionState
    extends State<VendorPartAndSubartSelection> {
  String? selectedPart;
  String? selectedSubPart;
  String? expandedPart;

  List<String> filteredPartsList = [];
  Map<String, List<PartEntity>> partsWithSubparts = {};
  Map<String, String> parentPartIds = {};

  @override
  void initState() {
    super.initState();
    context.read<PartListingBloc>().add(FetchPartsCatgoryEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PartListingBloc, PartListingState>(
      listener: (context, state) {
        if (state is PartCategoryError) {
          showMessageDialog(context, state.message, isError: true);
        } else if (state is PartCategoryLoaded) {
          setState(() {
            partsWithSubparts.clear();
            parentPartIds.clear();

            for (var category in state.partsCategory.data) {
              partsWithSubparts[category.name] = category.subParts;
              parentPartIds[category.name] = category.catId;
            }

            filteredPartsList = partsWithSubparts.keys.toList();
          });
        }
      },
      builder: (context, state) {
        return Container(
          decoration: customContainerDecoration(
              color: white, borderRadius: 12, borderColor: primaryColor),
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: AppSpacing.paddingH20V20,
                child: Row(
                  children: [
                    CustomButton(
                      text: "Back",
                      onPressed: widget.onBack,
                      backgroundColor: dargrey.withOpacity(0.3),
                      borderColor: transparent,
                      textStyle: AppTextStyle.bodyLargeBlack500,
                      borderRadius: 6,
                    ),
                    const Spacer(),
                    CustomButton(
                      text: "Continue",
                      onPressed: () {
                        if (selectedPart != null && selectedSubPart != null) {
                          widget.onNext();
                        }
                      },
                      backgroundColor:
                          selectedPart != null && selectedSubPart != null
                              ? primaryColor
                              : mintGreen.withOpacity(0.2),
                      borderColor:
                          selectedPart != null && selectedSubPart != null
                              ? primaryColor
                              : mintGreen,
                      textStyle: AppTextStyle.bodyLargeBlack500.copyWith(
                          color: selectedPart != null && selectedSubPart != null
                              ? white
                              : mintGreen),
                      icon: Icons.arrow_forward_ios,
                      borderRadius: 6,
                      iconColor: selectedPart != null && selectedSubPart != null
                          ? white
                          : mintGreen,
                      iconSize: 15,
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Divider(color: lightGray),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                child: Container(
                  height: 30,
                  decoration: BoxDecoration(
                    color: lightGray,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: TextField(
                    onChanged: (value) {
                      setState(() {
                        filteredPartsList = partsWithSubparts.keys
                            .where((part) => part
                                .toLowerCase()
                                .contains(value.toLowerCase()))
                            .toList();
                      });
                    },
                    cursorColor: dargrey,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: lightGray,
                      hintText: "Search",
                      hintStyle: AppTextStyle.bodyLargeBlack500.copyWith(
                          color: Colors.grey[300], fontWeight: FontWeight.w400),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon:
                          Icon(Icons.search, color: Colors.grey[300], size: 18),
                      suffixIcon: IconButton(
                        icon: Image.asset(AppImages.filter,
                            height: 40, width: 40),
                        onPressed: () {},
                      ),
                    ),
                    style: AppTextStyle.bodyLargeBlack500,
                  ),
                ),
              ),
              Expanded(
                child: state is PartCategoryLoading
                    ? const Center(
                        child: CircularProgressIndicator(color: primaryColor))
                    : filteredPartsList.isEmpty
                        ? const Center(child: Text("No parts available"))
                        : ListView.builder(
                            itemCount: filteredPartsList.length,
                            itemBuilder: (context, index) {
                              final part = filteredPartsList[index];
                              final subPartsList =
                                  partsWithSubparts[part] ?? [];

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        expandedPart =
                                            expandedPart == part ? null : part;
                                        selectedPart = part;
                                        VendorSessionController().selectedPart =
                                            selectedPart ?? "";
                                        VendorSessionController()
                                                .selectedPartID =
                                            parentPartIds[selectedPart] ?? "";

                                        debugPrint(
                                            "Selected Part ID: ${VendorSessionController().selectedPartID}");
                                      });
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 10, horizontal: 20),
                                      decoration: BoxDecoration(
                                        color: lightGray,
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                          color: expandedPart == part
                                              ? primaryColor.withOpacity(0.4)
                                              : lightGray,
                                        ),
                                      ),
                                      child: ListTile(
                                        leading: Image.asset(
                                          expandedPart == part
                                              ? AppImages.checkgreen
                                              : AppImages.check,
                                          height: 20,
                                          width: 20,
                                        ),
                                        title: Text(part,
                                            style:
                                                AppTextStyle.bodyLargeBlack500),
                                      ),
                                    ),
                                  ),
                                  if (expandedPart == part)
                                    Container(
                                      width: double.infinity,
                                      margin: const EdgeInsets.only(left: 20),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20),
                                      child: Column(
                                        children: subPartsList.map((subPart) {
                                          return GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                selectedSubPart = subPart.name;
                                                VendorSessionController()
                                                        .selectedSubPart =
                                                    subPart.name;
                                                VendorSessionController()
                                                        .selectedSubartID =
                                                    subPart.partNameId;

                                                debugPrint(
                                                    "Selected Subpart ID: ${VendorSessionController().selectedSubartID}");
                                              });
                                            },
                                            child: Container(
                                              margin: const EdgeInsets.only(
                                                  top: 5, bottom: 5),
                                              decoration: BoxDecoration(
                                                color:
                                                    mintGreen.withOpacity(0.3),
                                                border: Border.all(
                                                  color: selectedSubPart ==
                                                          subPart.name
                                                      ? primaryColor
                                                          .withOpacity(0.4)
                                                      : mintGreen
                                                          .withOpacity(0.3),
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: ListTile(
                                                contentPadding:
                                                    const EdgeInsets.only(
                                                        left: 40),
                                                leading: Image.asset(
                                                  selectedSubPart ==
                                                          subPart.name
                                                      ? AppImages.checkgreen
                                                      : AppImages.check,
                                                  height: 20,
                                                  width: 20,
                                                ),
                                                title: Text(subPart.name,
                                                    style: AppTextStyle
                                                        .bodyLargeBlack500),
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                ],
                              );
                            },
                          ),
              ),
            ],
          ),
        );
      },
    );
  }
}
