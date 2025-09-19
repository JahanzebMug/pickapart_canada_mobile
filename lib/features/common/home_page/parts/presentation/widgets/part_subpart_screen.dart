import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/vehicle_parts_entity.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/bloc/home_page_bloc.dart';

class SelectPartsSubparts extends StatefulWidget {
  final Function refreshUI;

  const SelectPartsSubparts({Key? key, required this.refreshUI})
      : super(key: key);

  @override
  State<SelectPartsSubparts> createState() => _SelectPartsSubpartsState();
}

class _SelectPartsSubpartsState extends State<SelectPartsSubparts> {
  final TextEditingController _searchController = TextEditingController();

  List<String> filteredParts = [];
  Map<String, List<Part>> partsWithSubparts = {};
  Map<String, String> partIds = {};
  String? selectedPart;

  @override
  void initState() {
    super.initState();
    context.read<HomePageBloc>().add(FetchPartsCatgoryEvent());
    _searchController.addListener(_filterParts);
  }

  void _filterParts() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredParts = partsWithSubparts.keys
          .where((part) => part.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            const Divider(color: primaryColor),
            Padding(
              padding: AppSpacing.paddingH20V20,
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Image.asset(
                      AppImages.dbackBtn,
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
                child: BlocBuilder<HomePageBloc, HomePageState>(
                  builder: (context, state) {
                    if (state is PartCategoryLoading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: white,
                        ),
                      );
                    } else if (state is PartCategoryError) {
                      return Center(
                        child: Text(
                          state.message,
                          style: const TextStyle(color: Colors.red),
                        ),
                      );
                    } else if (state is PartCategoryLoaded) {
                      partsWithSubparts.clear();
                      partIds.clear();

                      for (var category in state.partsCategory.data) {
                        partsWithSubparts[category.name] = category.subParts;
                        partIds[category.name] = category.catId;
                      }

                      // ✅ Prevent overwriting filtered list after search input
                      if (_searchController.text.isEmpty &&
                          filteredParts.isEmpty) {
                        filteredParts = partsWithSubparts.keys.toList();
                      }

                      return Column(
                        children: [
                          AppSpacing.height10,
                          _buildSearchField(),
                          AppSpacing.height10,
                          const Divider(color: blackTextColor),
                          _buildPartsList(),
                        ],
                      );
                    }

                    // else if (state is PartCategoryLoaded) {
                    //   // ✅ Clear and populate maps based on new API structure
                    //   partsWithSubparts.clear();
                    //   partIds.clear();

                    //   for (var category in state.partsCategory.data) {
                    //     partsWithSubparts[category.name] = category.subParts;
                    //     partIds[category.name] = category.catId;
                    //   }

                    //   filteredParts = partsWithSubparts.keys.toList();

                    //   return Column(
                    //     children: [
                    //       AppSpacing.height10,
                    //       _buildSearchField(),
                    //       AppSpacing.height10,
                    //       const Divider(color: blackTextColor),
                    //       _buildPartsList(),
                    //     ],
                    //   );
                    // }

                    return const SizedBox();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30),
      decoration: BoxDecoration(color: whitishGrey),
      height: 50,
      width: double.infinity,
      child: TextField(
        controller: _searchController,
        style: Theme.of(context)
            .textTheme
            .labelMedium!
            .copyWith(color: blackTextColor),
        textAlign: TextAlign.center,
        cursorColor: white,
        decoration: InputDecoration(
          hintText: 'Search Parts',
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

  Widget _buildPartsList() {
    return Expanded(
      child: ListView.builder(
        itemCount: filteredParts.length,
        itemBuilder: (context, partIndex) {
          final part = filteredParts[partIndex];
          final subparts = partsWithSubparts[part] ?? [];
          final isExpanded = selectedPart == part;

          return Column(
            children: [
              Container(
                color: whitishGrey,
                child: ExpansionTile(
                  key: ValueKey(part),
                  title: Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 30),
                      child: Text(
                        part,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium!
                            .copyWith(color: white),
                      ),
                    ),
                  ),
                  initiallyExpanded: isExpanded,
                  onExpansionChanged: (expanded) {
                    setState(() {
                      selectedPart = expanded ? part : null;
                    });
                  },
                  trailing: const SizedBox.shrink(),
                  tilePadding: EdgeInsets.zero,
                  childrenPadding: EdgeInsets.zero,
                  backgroundColor: whitishGrey,
                  shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero),
                  clipBehavior: Clip.none,
                  children: subparts.map((subPart) {
                    return Container(
                      color: midnightBlueGray,
                      child: Column(
                        children: [
                          ListTile(
                            title: Center(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                child: Text(
                                  subPart.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium!
                                      .copyWith(color: white),
                                ),
                              ),
                            ),
                            onTap: () {
                              // ✅ Save selected values using new API structure
                              SessionController().selectedPart = part;
                              SessionController().selectedPartID =
                                  partIds[part] ?? "";

                              SessionController().selectedSubart = subPart.name;
                              SessionController().selectedSubartID =
                                  subPart.partNameId;

                              debugPrint(
                                  "Selected Part ID: ${SessionController().selectedPartID}");
                              debugPrint(
                                  "Selected Subpart ID: ${SessionController().selectedSubartID}");

                              Navigator.pop(context);
                              Navigator.pop(context);
                              widget.refreshUI();
                            },
                          ),
                          const Divider(color: primaryColor, thickness: 0.2),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              const Divider(color: blackTextColor),
            ],
          );
        },
      ),
    );
  }
}
