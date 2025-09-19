// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_web.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/shared/part_update_make_model.dart';

class SearchWithYearMultiSelect extends StatefulWidget {
  final Function refreshUI;
  const SearchWithYearMultiSelect({Key? key, required this.refreshUI})
      : super(key: key);

  @override
  State<SearchWithYearMultiSelect> createState() =>
      _SearchWithYearMultiSelectState();
}

class _SearchWithYearMultiSelectState extends State<SearchWithYearMultiSelect> {
  final TextEditingController _searchController = TextEditingController();

  late final List<int> _allYears;
  late List<int> _filteredYears;
  final Set<int> _selectedYears = <int>{};

  @override
  void initState() {
    super.initState();
    // ================ Data: generate years 1900..current, newest first
    final int currentYear = DateTime.now().year;
    _allYears =
        List<int>.generate(currentYear - 1900 + 1, (i) => currentYear - i);
    _filteredYears = List<int>.from(_allYears);

    // ================ Preselect: keep previously selected years (if any)
    final prev = VendorSessionController().selectedYear;
    if (prev.isNotEmpty) _selectedYears.addAll(prev);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ================ Actions: filter list by search query
  void _filterYears(String query) {
    final q = query.trim();
    if (q.isEmpty) {
      setState(() => _filteredYears = List<int>.from(_allYears));
      return;
    }
    setState(() {
      _filteredYears =
          _allYears.where((year) => year.toString().contains(q)).toList();
    });
  }

  // ================ Actions: toggle year in selection
  void _toggleYearSelection(int year) {
    setState(() {
      if (_selectedYears.contains(year)) {
        _selectedYears.remove(year);
      } else {
        _selectedYears.add(year);
      }
    });
  }

  // ================ Actions: Next -> save and push
  Future<void> _onNextPressed() async {
    if (_selectedYears.isEmpty) return;
    VendorSessionController().selectedYear = _selectedYears.toList();
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PartUpdateSelectMakesModel(refreshUI: widget.refreshUI),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool hasSelection = _selectedYears.isNotEmpty;

    return SafeArea(
      child: Scaffold(
        backgroundColor: white,
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Container(
            // ================ Frame
            decoration: customContainerDecoration(
              color: white,
              borderRadius: 12,
              borderColor: primaryColor,
            ),
            width: double.infinity,
            child: Padding(
              padding: AppSpacing.paddingH20V20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ================ Header: Back / Next
                  Row(
                    children: [
                      CustomButton(
                        text: "Back",
                        onPressed: () => Navigator.pop(context),
                        backgroundColor: dargrey.withOpacity(0.3),
                        borderColor: transparent,
                        textStyle: AppTextStyle.bodyLargeBlack500,
                        borderRadius: 6,
                      ),
                      const Spacer(),
                      CustomButton(
                        text: "Next",
                        onPressed: _onNextPressed,
                        backgroundColor: hasSelection
                            ? primaryColor
                            : mintGreen.withOpacity(0.2),
                        borderColor: hasSelection ? primaryColor : mintGreen,
                        textStyle: AppTextStyle.bodyLargeBlack500.copyWith(
                          color: hasSelection ? white : mintGreen,
                        ),
                        icon: Icons.arrow_forward_ios,
                        iconSize: 15,
                        borderRadius: 6,
                        iconColor: hasSelection ? white : mintGreen,
                      ),
                    ],
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    child: Divider(color: lightGray),
                  ),

                  // ================ Search
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    height: 30,
                    decoration: BoxDecoration(
                      color: lightGray,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: _filterYears,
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

                  // ================ List of Years
                  Expanded(
                    child: ListView.builder(
                      itemCount: _filteredYears.length,
                      itemBuilder: (context, index) {
                        final year = _filteredYears[index];
                        final bool isSelected = _selectedYears.contains(year);

                        return GestureDetector(
                          onTap: () => _toggleYearSelection(year),
                          child: Container(
                            width: double.infinity,
                            margin: const EdgeInsets.symmetric(vertical: 5),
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
                                    year.toString(),
                                    style: AppTextStyle.bodyLargeBlack500,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
