import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_web.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';

import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';

import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/bloc/part_listing_bloc/part_listing_bloc.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/vehicle_parts_entity.dart';

class PartUpdateSelectPartsSubparts extends StatefulWidget {
  final Function refreshUI;

  const PartUpdateSelectPartsSubparts({
    Key? key,
    required this.refreshUI,
  }) : super(key: key);

  @override
  State<PartUpdateSelectPartsSubparts> createState() =>
      _PartUpdateSelectPartsSubpartsState();
}

class _PartUpdateSelectPartsSubpartsState
    extends State<PartUpdateSelectPartsSubparts> {
  final TextEditingController _searchController = TextEditingController();

  // Data structures (unchanged logic)
  final Map<String, List<PartEntity>> _partsWithSubparts = {};
  final Map<String, String> _partIds = {};
  List<String> _filteredParts = [];

  // UI state (like your Vendor-style sections)
  String? _expandedPartName;
  String? _selectedSubpartName;

  @override
  void initState() {
    super.initState();
    context.read<PartListingBloc>().add(FetchPartsCatgoryEvent());
    _searchController.addListener(_filterParts);
  }

  void _filterParts() {
    final q = _searchController.text.trim().toLowerCase();
    setState(() {
      _filteredParts = _partsWithSubparts.keys
          .where((p) => p.toLowerCase().contains(q))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterParts);
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _selectSubpart({
    required String partName,
    required String subpartName,
    required String? subpartId,
  }) async {
    // Save to session (same as before)
    final session = VendorSessionController();
    session.selectedPart = partName;
    session.selectedPartID = _partIds[partName] ?? "";
    session.selectedSubPart = subpartName;
    session.selectedSubartID = subpartId ?? "";

    // PRINT saved IDs
    debugPrint(
        "Selected Part: ${session.selectedPart} (id: ${session.selectedPartID})");
    debugPrint(
        "Selected Subpart: ${session.selectedSubPart} (id: ${session.selectedSubartID})");

    Navigator.pop(context);
    Navigator.pop(context);
    widget.refreshUI();
  }

  @override
  Widget build(BuildContext context) {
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
              // Header (Back button like your preferred style)
              Padding(
                padding: AppSpacing.paddingH20V20,
                child: Row(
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
                    const SizedBox(width: 88), // balance spacing
                  ],
                ),
              ),

              // Search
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
                    controller: _searchController,
                    cursorColor: dargrey,
                    onChanged: (_) => _filterParts(),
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

              // Body (Bloc + List)
              Expanded(
                child: BlocConsumer<PartListingBloc, PartListingState>(
                  listener: (context, state) {
                    if (state is PartCategoryError) {
                      showMessageDialog(context, state.message, isError: true);
                    }
                  },
                  builder: (context, state) {
                    if (state is PartCategoryLoading) {
                      return const Center(
                        child: CircularProgressIndicator(color: primaryColor),
                      );
                    }

                    if (state is PartCategoryLoaded) {
                      // Build maps once on load
                      _partsWithSubparts.clear();
                      _partIds.clear();
                      for (final cat in state.partsCategory.data) {
                        _partsWithSubparts[cat.name] = cat.subParts;
                        _partIds[cat.name] = cat.catId;
                      }

                      // Initialize filtered if needed
                      if (_searchController.text.isEmpty &&
                          _filteredParts.isEmpty) {
                        _filteredParts = _partsWithSubparts.keys.toList();
                      }

                      if (_filteredParts.isEmpty) {
                        return const Center(child: Text("No parts available"));
                      }

                      return ListView.builder(
                        itemCount: _filteredParts.length,
                        itemBuilder: (context, index) {
                          final partName = _filteredParts[index];
                          final isExpanded = _expandedPartName == partName;
                          final subparts = _partsWithSubparts[partName] ??
                              const <PartEntity>[];

                          return Column(
                            children: [
                              // Part row (card-style with check icon and subtle border)
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _expandedPartName =
                                        isExpanded ? null : partName;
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
                                      color: isExpanded
                                          ? primaryColor.withOpacity(0.4)
                                          : veryLightGray,
                                    ),
                                  ),
                                  child: ListTile(
                                    leading: Image.asset(
                                      isExpanded
                                          ? AppImages.checkgreen
                                          : AppImages.check,
                                      height: 20,
                                      width: 20,
                                    ),
                                    title: Text(
                                      partName,
                                      style: AppTextStyle.bodyLargeBlack500,
                                    ),
                                  ),
                                ),
                              ),

                              // Expanded Subparts (styled like models list)
                              if (isExpanded)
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
                                    children: subparts.map((sp) {
                                      final bool isSelected =
                                          _selectedSubpartName == sp.name;
                                      return GestureDetector(
                                        onTap: () {
                                          setState(() =>
                                              _selectedSubpartName = sp.name);
                                          _selectSubpart(
                                            partName: partName,
                                            subpartName: sp.name,
                                            subpartId: sp.partNameId,
                                          );
                                        },
                                        child: Container(
                                          margin: const EdgeInsets.symmetric(
                                              vertical: 5),
                                          decoration: BoxDecoration(
                                            color: lightGreenCol,
                                            border: Border.all(
                                              color: isSelected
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
                                              isSelected
                                                  ? AppImages.checkgreen
                                                  : AppImages.check,
                                              height: 20,
                                              width: 20,
                                            ),
                                            title: Text(
                                              sp.name,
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
                      );
                    }

                    // Default/empty
                    return const SizedBox();
                  },
                ),
              ),

              AppSpacing.height10,
            ],
          ),
        ),
      ),
    );
  }
}
