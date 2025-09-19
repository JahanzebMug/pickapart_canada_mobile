import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_web.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';

import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/bloc/part_listing_bloc/part_listing_bloc.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/shared/part_update_part_subpart.dart';

class PartUpdateSelectCategories extends StatefulWidget {
  final Function refreshUI;
  const PartUpdateSelectCategories({Key? key, required this.refreshUI})
      : super(key: key);

  @override
  State<PartUpdateSelectCategories> createState() =>
      _PartUpdateSelectCategoriesState();
}

class _PartUpdateSelectCategoriesState
    extends State<PartUpdateSelectCategories> {
  final TextEditingController _searchController = TextEditingController();

  final String vendorId = VendorSessionController().vandorId;

  List<dynamic> _categories = [];
  List<dynamic> _filtered = [];

  // For row highlighting (matches make/model styling you liked)
  String? _selectedCategoryName;

  @override
  void initState() {
    super.initState();
    context.read<PartListingBloc>().add(
          FetchInventoryCategoryEvent(vendorID: vendorId),
        );
    _searchController.addListener(_filterCategories);
  }

  void _filterCategories() {
    final q = _searchController.text.trim().toLowerCase();
    if (q.isEmpty) {
      setState(() => _filtered = List.from(_categories));
      return;
    }
    setState(() {
      _filtered = _categories.where((c) {
        final title = (c.inveClass ?? '').toString().toLowerCase();
        final id = (c.inveId ?? '').toString().toLowerCase();
        return title.contains(q) || id.contains(q);
      }).toList();
    });
  }

  Future<void> _selectCategory(dynamic category) async {
    // Save to session (as before)
    final session = VendorSessionController();
    session.selectedCategory = category.inveClass ?? '';
    session.selectedCategoryId = category.inveId ?? '';

    // UI highlight
    setState(() => _selectedCategoryName = session.selectedCategory);

    // PRINT selected (id + label)
    debugPrint(
      'CATEGORY SAVED => ${session.selectedCategory} (id: ${session.selectedCategoryId})',
    );

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            PartUpdateSelectPartsSubparts(refreshUI: widget.refreshUI),
      ),
    );

    widget.refreshUI();
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterCategories);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Material(
        // ensure TextFields have a Material ancestor
        color: Colors.transparent,
        child: BlocConsumer<PartListingBloc, PartListingState>(
          listener: (context, state) {
            if (state is InventoryCategoryError) {
              showMessageDialog(context, state.message, isError: true);
            } else if (state is InventoryCategoryLoaded) {
              setState(() {
                _categories = state.inventoryCategoryRes.data;
                _filtered = List.from(_categories);
              });
            }
          },
          builder: (context, state) {
            return Container(
              decoration: customContainerDecoration(
                color: white,
              ),
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header — Back (like your preferred UI)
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
                        // keep space balanced
                        const SizedBox(width: 88),
                      ],
                    ),
                  ),

                  // Search bar (same style)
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
                        controller: _searchController,
                        cursorColor: dargrey,
                        onChanged: (_) => _filterCategories(),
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

                  // List
                  Expanded(
                    child: state is InventoryCategoryLoading
                        ? const Center(
                            child:
                                CircularProgressIndicator(color: primaryColor),
                          )
                        : _filtered.isEmpty
                            ? const Center(
                                child: Text("No categories available"))
                            : ListView.builder(
                                itemCount: _filtered.length,
                                itemBuilder: (context, index) {
                                  final item = _filtered[index];
                                  final title =
                                      (item.inveClass ?? '').toString();
                                  final isSelected =
                                      _selectedCategoryName == title;

                                  return GestureDetector(
                                    onTap: () => _selectCategory(item),
                                    child: Container(
                                      width: double.infinity,
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 20),
                                      decoration: BoxDecoration(
                                        color: veryLightGray,
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                          color: isSelected
                                              ? primaryColor.withOpacity(0.4)
                                              : veryLightGray,
                                        ),
                                      ),
                                      child: ListTile(
                                        leading: Image.asset(
                                          isSelected
                                              ? AppImages.checkgreen
                                              : AppImages.check,
                                          height: 20,
                                          width: 20,
                                        ),
                                        title: Text(
                                          title,
                                          style: AppTextStyle.bodyLargeBlack500,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
