import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_web.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/vehicle_make_model_entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/bloc/part_listing_bloc/part_listing_bloc.dart';

class VendorSelectMakeSection extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;

  const VendorSelectMakeSection({
    Key? key,
    required this.onBack,
    required this.onNext,
  }) : super(key: key);

  @override
  State<VendorSelectMakeSection> createState() =>
      _VendorSelectMakeSectionState();
}

class _VendorSelectMakeSectionState extends State<VendorSelectMakeSection> {
  String? selectedMake;
  String? selectedModel;
  String? expandedMake;

  List<Data> vehicleMakes = [];
  List<Data> filteredVehicleMakes = [];

  @override
  void initState() {
    super.initState();
    context.read<PartListingBloc>().add(FetchVehiclesMakeModelEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PartListingBloc, PartListingState>(
      listener: (context, state) {
        if (state is VehicleMakeModelError) {
          showMessageDialog(context, state.message, isError: true);
        } else if (state is VehicleMakeModelLoaded) {
          setState(() {
            vehicleMakes = state.vehicleResponse.data;
            filteredVehicleMakes = List.from(vehicleMakes);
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
                      borderColor: transparent,
                      textStyle: AppTextStyle.bodyLargeBlack500,
                      borderRadius: 6,
                    ),
                    const Spacer(),
                    CustomButton(
                      text: "Continue",
                      onPressed: () {
                        if (selectedMake != null && selectedModel != null) {
                          widget.onNext();
                        }
                      },
                      backgroundColor:
                          selectedMake != null && selectedModel != null
                              ? primaryColor
                              : mintGreen.withOpacity(0.2),
                      borderColor: selectedMake != null && selectedModel != null
                          ? primaryColor
                          : mintGreen,
                      textStyle: AppTextStyle.bodyLargeBlack500.copyWith(
                          color: selectedMake != null && selectedModel != null
                              ? white
                              : mintGreen),
                      icon: Icons.arrow_forward_ios,
                      borderRadius: 6,
                      iconSize: 15,
                      iconColor: selectedMake != null && selectedModel != null
                          ? white
                          : mintGreen,
                    ),
                  ],
                ),
              ),

              // Search TextField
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
                        filteredVehicleMakes = vehicleMakes
                            .where((make) => make.name
                                .toLowerCase()
                                .contains(value.toLowerCase()))
                            .toList();
                      });
                    },
                    cursorColor: dargrey,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: lightGray,
                      hintText: AppLabelsWeb.search,
                      hintStyle: AppTextStyle.bodyLargeBlack500.copyWith(
                          color: Colors.grey[300], fontWeight: FontWeight.w400),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: Colors.grey[300],
                        size: 18,
                      ),
                      suffixIcon: IconButton(
                        icon: Image.asset(
                          AppImages.filter,
                          height: 40,
                          width: 40,
                        ),
                        onPressed: () {},
                      ),
                    ),
                    style: AppTextStyle.bodyLargeBlack500,
                  ),
                ),
              ),

              Expanded(
                child: state is VehicleMakeModelLoading
                    ? const Center(
                        child: CircularProgressIndicator(color: primaryColor))
                    : ListView.builder(
                        itemCount: filteredVehicleMakes.length,
                        itemBuilder: (context, index) {
                          final makeEntity = filteredVehicleMakes[index];

                          return Column(
                            children: [
                              // Parent Make Container
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    expandedMake =
                                        expandedMake == makeEntity.name
                                            ? null
                                            : makeEntity.name;
                                    selectedMake = makeEntity.name;
                                    VendorSessionController().make =
                                        selectedMake ?? "";

                                    VendorSessionController().makeId =
                                        makeEntity.makeId;

                                    debugPrint(
                                        " MAKE ID IS ${VendorSessionController().makeId}");
                                  });
                                },
                                child: Container(
                                  width: double.infinity,
                                  margin: const EdgeInsets.symmetric(
                                      vertical: 5, horizontal: 20),
                                  decoration: BoxDecoration(
                                    color: veryLightGray,
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: expandedMake == makeEntity.name
                                          ? primaryColor.withOpacity(0.4)
                                          : veryLightGray,
                                    ),
                                  ),
                                  child: ListTile(
                                    leading: Image.asset(
                                      expandedMake == makeEntity.name
                                          ? AppImages.checkgreen
                                          : AppImages.check,
                                      height: 20,
                                      width: 20,
                                    ),
                                    title: Text(
                                      makeEntity.name,
                                      style: AppTextStyle.bodyLargeBlack500,
                                    ),
                                  ),
                                ),
                              ),

                              // Expanded List (Models)
                              if (expandedMake == makeEntity.name)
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
                                    children:
                                        makeEntity.model.map((modelEntity) {
                                      return GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            selectedModel = modelEntity.name;
                                            VendorSessionController().model =
                                                selectedModel!;

                                            VendorSessionController().modelId =
                                                modelEntity.modelId;

                                            debugPrint(
                                                " MODEL ID IS ${VendorSessionController().modelId}");
                                          });
                                        },
                                        child: Container(
                                          margin: const EdgeInsets.only(
                                              top: 5, bottom: 5),
                                          decoration: BoxDecoration(
                                            color: lightGreenCol,
                                            border: Border.all(
                                              color: selectedModel ==
                                                      modelEntity.name
                                                  ? primaryColor
                                                      .withOpacity(0.4)
                                                  : mintGreen.withOpacity(0.1),
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(6),
                                          ),
                                          child: ListTile(
                                            contentPadding:
                                                const EdgeInsets.only(left: 40),
                                            leading: Image.asset(
                                              selectedModel == modelEntity.name
                                                  ? AppImages.checkgreen
                                                  : AppImages.check,
                                              height: 20,
                                              width: 20,
                                            ),
                                            title: Text(
                                              modelEntity.name,
                                              style: AppTextStyle
                                                  .bodyLargeBlack500,
                                            ),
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
