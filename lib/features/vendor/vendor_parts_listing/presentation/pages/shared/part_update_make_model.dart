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

class PartUpdateSelectMakesModel extends StatefulWidget {
  final Function refreshUI;
  const PartUpdateSelectMakesModel({Key? key, required this.refreshUI})
      : super(key: key);

  @override
  State<PartUpdateSelectMakesModel> createState() =>
      _PartUpdateSelectMakesModelState();
}

class _PartUpdateSelectMakesModelState
    extends State<PartUpdateSelectMakesModel> {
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

  void _filterMakes(String value) {
    setState(() {
      filteredVehicleMakes = vehicleMakes
          .where((make) =>
              make.name.toLowerCase().contains(value.trim().toLowerCase()))
          .toList();
    });
  }

  Future<void> _handleModelTap(Data makeEntity, Model modelEntity) async {
    // Save model
    final session = VendorSessionController();
    selectedModel = modelEntity.name;
    session.model = selectedModel!;
    session.modelId = modelEntity.modelId;

    // PRINT model & make IDs (from session)
    debugPrint(
      'MODEL SAVED => ${session.model} (id: ${session.modelId}), '
      'MAKE => ${session.make} (id: ${session.makeId})',
    );

    // Keep original behavior: navigate away immediately after selecting model.
    Navigator.pop(context);
    Navigator.pop(context);
    widget.refreshUI();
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
        return SafeArea(
          child: Material(
            color: Colors.transparent,
            child: Container(
              decoration: customContainerDecoration(
                color: white,
              ),
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back button (header)
                  Padding(
                    padding: AppSpacing.paddingH20V20,
                    child: CustomButton(
                      text: "Back",
                      onPressed: () => Navigator.pop(context),
                      backgroundColor: dargrey.withOpacity(0.3),
                      borderColor: transparent,
                      textStyle: AppTextStyle.bodyLargeBlack500,
                      borderRadius: 6,
                    ),
                  ),

                  // Search field
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 20),
                    child: Container(
                      height: 30,
                      decoration: BoxDecoration(
                        color: lightGray,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: TextField(
                        onChanged: _filterMakes,
                        cursorColor: dargrey,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: lightGray,
                          hintText: AppLabelsWeb.search,
                          hintStyle: AppTextStyle.bodyLargeBlack500.copyWith(
                            color: Colors.grey[300],
                            fontWeight: FontWeight.w400,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 0,
                          ),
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
                            child:
                                CircularProgressIndicator(color: primaryColor),
                          )
                        : ListView.builder(
                            itemCount: filteredVehicleMakes.length,
                            itemBuilder: (context, index) {
                              final makeEntity = filteredVehicleMakes[index];

                              return Column(
                                children: [
                                  // MAKE row
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        expandedMake =
                                            expandedMake == makeEntity.name
                                                ? null
                                                : makeEntity.name;

                                        // Save make
                                        final session =
                                            VendorSessionController();
                                        selectedMake = makeEntity.name;
                                        session.make = selectedMake ?? "";
                                        session.makeId = makeEntity.makeId;

                                        // PRINT make (and keep current model if any)
                                        debugPrint(
                                          'MAKE SAVED => ${session.make} (id: ${session.makeId})',
                                        );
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

                                  // MODELS under the expanded make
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
                                        children: makeEntity.model.map((model) {
                                          final bool isSelected =
                                              selectedModel == model.name;
                                          return GestureDetector(
                                            onTap: () => _handleModelTap(
                                                makeEntity, model),
                                            child: Container(
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 5),
                                              decoration: BoxDecoration(
                                                color: lightGreenCol,
                                                border: Border.all(
                                                  color: isSelected
                                                      ? primaryColor
                                                          .withOpacity(0.4)
                                                      : mintGreen
                                                          .withOpacity(0.1),
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: ListTile(
                                                contentPadding:
                                                    const EdgeInsets.only(
                                                        left: 40),
                                                leading: Image.asset(
                                                  isSelected
                                                      ? AppImages.checkgreen
                                                      : AppImages.check,
                                                  height: 20,
                                                  width: 20,
                                                ),
                                                title: Text(
                                                  model.name,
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
            ),
          ),
        );
      },
    );
  }
}
