import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/inventory_category_entity.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/widgets/part_subpart_screen.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/bloc/home_page_bloc.dart';

class SelectCategories extends StatefulWidget {
  final Function refreshUI;
  const SelectCategories({Key? key, required this.refreshUI}) : super(key: key);

  @override
  State<SelectCategories> createState() => _SelectCategoriesState();
}

class _SelectCategoriesState extends State<SelectCategories> {
  final TextEditingController searchController = TextEditingController();
  String? selectedCategory;
  String? selectedCategoryId; // To store the category ID
  List<InventoryItemEntity> categories = [];
  List<InventoryItemEntity> filteredCategories = [];

  @override
  void initState() {
    super.initState();
    // Fetch categories from API
    context.read<HomePageBloc>().add(const FetchInventoryCategoryEvent());
    searchController.addListener(_filterCategories);
  }

  void _filterCategories() {
    final query = searchController.text.toLowerCase();
    setState(() {
      filteredCategories = categories
          .where(
              (category) => category.inveTypeId.toLowerCase().contains(query))
          .toList();
    });
  }

  void selectCategory(InventoryItemEntity category) async {
    // Save selected category name and ID
    SessionController().selectedCategory = category.inveTypeId;
    SessionController().selectedCategoryId = category.name;

    debugPrint(
        "Selected Category Name: ${SessionController().selectedCategory}");
    debugPrint(
        "Selected Category ID: ${SessionController().selectedCategoryId}");

    await Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) =>
              SelectPartsSubparts(refreshUI: widget.refreshUI)),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocConsumer<HomePageBloc, HomePageState>(
          listener: (context, state) {
            if (state is InventoryCategoryError) {
              showMessageDialog(context, state.message, isError: true);
            } else if (state is InventoryCategoryLoaded) {
              setState(() {
                categories = state.inventoryCategoryRes.data;
                filteredCategories =
                    List.from(categories); // Ensure search works
              });
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                const Divider(color: primaryColor),
                Padding(
                  padding: AppSpacing.paddingH20V20,
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Image.asset(
                          AppImages.singleBackBtn,
                          height: 30,
                          width: 30,
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Image.asset(
                            AppImages.appIdentity,
                            height: 40,
                          ),
                        ),
                      ),
                      const SizedBox(width: 30),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(color: whitishGrey),
                    child: Column(
                      children: [
                        AppSpacing.height10,
                        _buildSearchField(),
                        AppSpacing.height10,
                        state is InventoryCategoryLoading
                            ? const Padding(
                                padding: EdgeInsets.only(top: 180),
                                child: Center(
                                  child: CircularProgressIndicator(
                                    color: white,
                                  ),
                                ),
                              )
                            : filteredCategories.isEmpty
                                ? const Center(
                                    child: Text("No categories available"))
                                : Expanded(child: _buildCategoryList()),
                        AppSpacing.height20,
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30),
      height: 50,
      width: double.infinity,
      decoration: BoxDecoration(
        color: whitishGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: searchController,
        style: Theme.of(context)
            .textTheme
            .labelMedium!
            .copyWith(color: blackTextColor),
        textAlign: TextAlign.center,
        cursorColor: white,
        decoration: InputDecoration(
          hintText: 'Search Category',
          hintStyle: Theme.of(context)
              .textTheme
              .labelMedium!
              .copyWith(color: blackTextColor),
          filled: true,
          fillColor: white.withOpacity(0.3),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: const BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: const BorderSide(color: Colors.transparent),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryList() {
    return ListView.builder(
      itemCount: filteredCategories.length,
      itemBuilder: (context, index) {
        final category = filteredCategories[index];
        return Column(
          children: [
            ListTile(
              title: Center(
                child: Text(
                  category.inveTypeId,
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium!
                      .copyWith(color: white),
                ),
              ),
              onTap: () => selectCategory(category),
            ),
            const Divider(color: blackTextColor),
          ],
        );
      },
    );
  }
}
