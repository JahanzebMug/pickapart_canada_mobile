// ignore_for_file: unused_local_variable, unused_element

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/mobile/app_bar.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/bloc/home_page_bloc.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/pages/data_table_mobile.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/widgets/locations_filters.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/widgets/search_with_year.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/widgets/select_categoryise.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/widgets/vin_number_barcode_scan.dart';

class SearchResultDataTableMobile extends StatefulWidget {
  const SearchResultDataTableMobile({
    super.key,
  });

  @override
  State<SearchResultDataTableMobile> createState() =>
      _SearchResultDataTableMobileState();
}

class _SearchResultDataTableMobileState
    extends State<SearchResultDataTableMobile> {
  TextEditingController vinNumberController = TextEditingController();
  String vinManualValue = "";
  void refreshUI() {
    vinNumberController.text = SessionController().vinNumberBarcode;

    context.read<HomePageBloc>().add(FetchSearchResultsEvent(
        pageNo: 1,
        pageLength: 3,
        makeId: SessionController().makeId,
        modelId: SessionController().modelId,
        year: SessionController().selectedYear,
        partId: SessionController().selectedPartID,
        subPartId: SessionController().selectedSubartID,
        inventoryClass: SessionController().selectedCategory,
        stateName: SessionController().selectedStatus,
        sortBy: SessionController().selectedSortBy,
        location: SessionController().selectedLocation,
        country: SessionController().selectedComminity,
        lat: SessionController().lat.toString(),
        long: SessionController().lang.toString(),
        disValue: SessionController().selectedDistance));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final session = SessionController();

    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(
          isSearchScreen: true,
          onBackPressed: () {
            Navigator.of(context).pop();
          },
          isHomePage: true,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              /// BlocConsumer only wraps the VIN section
              BlocConsumer<HomePageBloc, HomePageState>(
                listener: (context, state) {
                  if (state is ScanVinNumberLoaded) {
                    vinNumberController.clear();
                    final vinData = state.vinScanEntity.basic;
                    SessionController().selectedYear = vinData.year;
                    SessionController().make = vinData.make;
                    SessionController().model = vinData.model;
                    setState(() {});
                    if (SessionController().selectedYear != "" &&
                        SessionController().make != "" &&
                        SessionController().model != "") {
                      context.read<HomePageBloc>().add(FetchSearchResultsEvent(
                            pageNo: 1,
                            pageLength: 3,
                            makeId: SessionController().makeId,
                            modelId: SessionController().modelId,
                            year: SessionController().selectedYear,
                            partId: SessionController().selectedPartID,
                            subPartId: SessionController().selectedSubartID,
                            inventoryClass:
                                SessionController().selectedCategory,
                            stateName: SessionController().selectedStatus,
                            sortBy: SessionController().selectedSortBy,
                            location: SessionController().selectedLocation,
                            country: SessionController().selectedComminity,
                            lat: SessionController().lat.toString(),
                            long: SessionController().lang.toString(),
                            disValue: SessionController().selectedDistance,
                          ));
                    }
                  }

                  if (state is ScanVinNumberError) {
                    showMessageDialog(context, state.message, isError: true);
                    refreshUI();
                  }
                },
                builder: (context, state) {
                  final isLoading = state is ScanVinNumberLoading;
                  return Container(
                    width: double.infinity,
                    color: backgroundLight,
                    child: Container(
                      margin: const EdgeInsets.only(
                        left: 10,
                        right: 10,
                        top: 20,
                      ),
                      height: 120,
                      width: double.infinity,
                      decoration: customContainerDecoration(
                        color: customGreenColor,
                        borderRadius: 12,
                      ),
                      child: Padding(
                        padding: AppSpacing.paddingH10V10,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  flex: 5,
                                  child: Container(
                                    height:
                                        44, // Slightly increased height for better vertical alignment
                                    decoration: BoxDecoration(
                                      color: white,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Center(
                                      child: TextField(
                                        onChanged: (v) {
                                          setState(() {
                                            vinManualValue = v;
                                          });
                                        },
                                        controller: vinNumberController,
                                        cursorColor: black,
                                        textAlignVertical:
                                            TextAlignVertical.center,
                                        decoration: InputDecoration(
                                          isCollapsed:
                                              true, // Removes default internal padding
                                          hintText: AppLabelMobile.enterVin,
                                          hintStyle: AppTextStyle
                                              .labelMediumBlack17
                                              .copyWith(fontSize: 12),
                                          border: InputBorder.none,
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  vertical: 12, horizontal: 20),
                                        ),
                                        style:
                                            AppTextStyle.labelMedium.copyWith(
                                          color: blackTextColor,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                AppSpacing.width10,
                                Expanded(
                                  flex: 1,
                                  child: Container(
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: primaryColor,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: vinManualValue == ""
                                        ? IconButton(
                                            onPressed: () async {
                                              await Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      VinNumberBarCodeScan(
                                                    refreshUI: refreshUI,
                                                  ),
                                                ),
                                              );
                                            },
                                            icon:
                                                Image.asset(AppImages.barcode),
                                          )
                                        : isLoading
                                            ? const Center(
                                                child: SizedBox(
                                                  height: 20,
                                                  width: 20,
                                                  child:
                                                      CircularProgressIndicator(
                                                    strokeWidth: 2.0,
                                                    color: white,
                                                  ),
                                                ),
                                              )
                                            : IconButton(
                                                onPressed: () async {
                                                  if (vinManualValue
                                                      .isNotEmpty) {
                                                    context
                                                        .read<HomePageBloc>()
                                                        .add(
                                                          ScanVinNumberEvent(
                                                              vinNumber:
                                                                  vinManualValue),
                                                        );
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      const SnackBar(
                                                        content: Text(
                                                            'Please enter a VIN number'),
                                                      ),
                                                    );
                                                  }
                                                },
                                                icon: const Icon(Icons.search,
                                                    color: white),
                                              ),
                                  ),
                                ),
                              ],
                            ),
                            AppSpacing.height10,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GestureDetector(
                                  onTap: () async {
                                    setState(() {
                                      SessionController().selectedCategory = "";
                                      SessionController().selectedYear = "";
                                      SessionController().make = "";
                                      SessionController().model = "";
                                      SessionController().selectedPart = "";
                                      SessionController().selectedSubart = "";
                                      SessionController().selectedLocation = "";
                                      SessionController().selectedComminity =
                                          "";
                                      SessionController().vinNumberBarcode = "";
                                    });
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => SearchWithYear(
                                            refreshUI: refreshUI),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    decoration: customContainerDecoration(
                                      color: white,
                                      borderColor: customGreenColor,
                                      borderRadius: 6,
                                    ),
                                    child: Padding(
                                      padding: AppSpacing.paddingH10V10,
                                      child: Row(
                                        children: [
                                          Text(
                                            AppLabelMobile.selectYears,
                                            style: AppTextStyle
                                                .bodyLargeBlack50010,
                                          ),
                                          const Icon(
                                            Icons.arrow_forward_ios,
                                            color: blackTextColor,
                                            size: 10,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () async {
                                    SessionController().selectedYear == ""
                                        ? showMessageDialog(context,
                                            "Please Select Year Make Model First",
                                            isWarning: true)
                                        : await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    SelectCategories(
                                                        refreshUI: refreshUI)),
                                          );
                                  },
                                  child: Container(
                                    decoration: customContainerDecoration(
                                      color: white,
                                      borderColor: white,
                                      borderRadius: 6,
                                    ),
                                    child: Padding(
                                      padding: AppSpacing.paddingH10V10,
                                      child: Row(
                                        children: [
                                          Text(
                                            AppLabelMobile.selectParts,
                                            style: AppTextStyle
                                                .bodyLargeBlack50010,
                                          ),
                                          const Icon(
                                            Icons.arrow_forward_ios,
                                            color: blackTextColor,
                                            size: 10,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () async {
                                    SessionController().selectedYear == "" ||
                                            SessionController().selectedPart ==
                                                ""
                                        ? showMessageDialog(context,
                                            "Please Select Parts First",
                                            isWarning: true)
                                        : await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    LocationFilters(
                                                        refreshUI: refreshUI)),
                                          );
                                  },
                                  child: Container(
                                    decoration: customContainerDecoration(
                                      color: white,
                                      borderColor: white,
                                      borderRadius: 6,
                                    ),
                                    child: Padding(
                                      padding: AppSpacing.paddingH10V10,
                                      child: Row(
                                        children: [
                                          Text(
                                            AppLabelMobile.selectLocations,
                                            style: AppTextStyle
                                                .bodyLargeBlack50010,
                                          ),
                                          const Icon(
                                            Icons.arrow_forward_ios,
                                            color: blackTextColor,
                                            size: 10,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),

              /// Static DataTable section — no Bloc logic
              Container(
                height: 600,
                width: double.infinity,
                color: backgroundLight,
                child: const Padding(
                  padding: AppSpacing.paddingH10V10,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: DataTableMobile()),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
