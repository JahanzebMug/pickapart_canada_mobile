import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/vehicle_make_model_entity.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/bloc/home_page_bloc.dart';

class SelectMakesModel extends StatefulWidget {
  final Function refreshUI;
  const SelectMakesModel({Key? key, required this.refreshUI}) : super(key: key);

  @override
  State<SelectMakesModel> createState() => _SelectMakesModelState();
}

class _SelectMakesModelState extends State<SelectMakesModel> {
  final TextEditingController _searchController = TextEditingController();
  List<Data> allMakesList = [];
  List<Data> filteredMakesList = [];
  String? selectedMake;

  @override
  void initState() {
    super.initState();

    context.read<HomePageBloc>().add(FetchVehiclesMakeModelEvent());

    _searchController.addListener(_filterMakes);
  }

  void _filterMakes() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredMakesList = allMakesList
          .where((make) => make.name.toLowerCase().contains(query))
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
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: SizedBox(
                      child: Row(
                        children: [
                          Image.asset(
                            AppImages.dbackBtn,
                            height: 30,
                            width: 30,
                          ),
                        ],
                      ),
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
                child: Stack(
                  children: [
                    BlocBuilder<HomePageBloc, HomePageState>(
                      builder: (context, state) {
                        if (state is VehicleMakeModelLoading) {
                          return const Center(
                              child: CircularProgressIndicator(
                            color: white,
                          ));
                        } else if (state is VehicleMakeModelError) {
                          return Center(
                            child: Text(
                              state.message,
                              style: const TextStyle(color: Colors.red),
                            ),
                          );
                        } else if (state is VehicleMakeModelLoaded) {
                          allMakesList = state.vehicleResponse.data;

// ✅ Only reset filtered list if search is empty and it's not already populated
                          if (_searchController.text.isEmpty &&
                              filteredMakesList.isEmpty) {
                            filteredMakesList = List.from(allMakesList);
                          }

                          return Column(
                            children: [
                              AppSpacing.height10,
                              _buildSearchField(),
                              AppSpacing.height10,
                              const Divider(color: blackTextColor),
                              _buildMakesList(),
                            ],
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                    if (context.watch<HomePageBloc>().state
                        is VehicleMakeModelLoading)
                      const Center(
                          child: CircularProgressIndicator(
                        color: white,
                      )),
                  ],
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
      height: 50,
      width: double.infinity,
      decoration: BoxDecoration(
        color: whitishGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: _searchController,
        style: Theme.of(context)
            .textTheme
            .labelMedium!
            .copyWith(color: blackTextColor),
        textAlign: TextAlign.center,
        cursorColor: white,
        decoration: InputDecoration(
          hintText: 'Search Makes / Models',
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

  Widget _buildMakesList() {
    return Expanded(
      child: ListView.builder(
        itemCount: filteredMakesList.length,
        itemBuilder: (context, makeIndex) {
          final make = filteredMakesList[makeIndex];
          final isExpanded = selectedMake == make.name;
          final models = make.model;

          return Column(
            children: [
              Container(
                color: whitishGrey,
                child: ExpansionTile(
                  key: ValueKey(make.name),
                  title: Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 30),
                      child: Text(
                        make.name,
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
                      selectedMake = expanded ? make.name : null;
                    });
                  },
                  trailing: const SizedBox.shrink(),
                  tilePadding: EdgeInsets.zero,
                  childrenPadding: EdgeInsets.zero,
                  backgroundColor: whitishGrey,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                  clipBehavior: Clip.none,
                  children: models.map((model) {
                    return Container(
                      color: midnightBlueGray,
                      child: Column(
                        children: [
                          ListTile(
                            title: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0),
                                child: Text(
                                  model.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium!
                                      .copyWith(color: white),
                                ),
                              ),
                            ),
                            onTap: () async {
                              // Save Make and Model IDs
                              SessionController().make = make.name;
                              SessionController().makeId = make.makeId;

                              SessionController().model = model.name;
                              SessionController().modelId = model.modelId;

                              debugPrint(
                                  "MAKE ID: ${SessionController().makeId}");
                              debugPrint(
                                  "MODEL ID: ${SessionController().modelId}");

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
