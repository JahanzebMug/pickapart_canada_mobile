import 'package:flutter/material.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/constant_list/home_page_filters_list.dart';
import 'package:picksapart/core/constant/util.dart';

class LocationFilters extends StatefulWidget {
  final Function refreshUI;
  const LocationFilters({Key? key, required this.refreshUI}) : super(key: key);

  @override
  State<LocationFilters> createState() => _LocationFiltersState();
}

class _LocationFiltersState extends State<LocationFilters> {
  final TextEditingController _searchController = TextEditingController();

  List<String> filteredLocations = [];
  String? selectedLocation;

  @override
  void initState() {
    super.initState();
    // Initially, show all locations.
    filteredLocations = List.from(locations);
    _searchController.addListener(_filterLocations);
  }

  void _filterLocations() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredLocations = locations
          .where((location) => location.toLowerCase().contains(query))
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
            // Background container with a search field and the list.
            Expanded(
              child: Container(
                decoration: BoxDecoration(color: whitishGrey),
                child: Column(
                  children: [
                    AppSpacing.height10,
                    // Search Field for filtering locations.
                    Container(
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
                          hintText: 'Search Locations',
                          hintStyle: Theme.of(context)
                              .textTheme
                              .labelMedium!
                              .copyWith(color: blackTextColor),
                          filled: true,
                          fillColor: white.withOpacity(0.3),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide:
                                const BorderSide(color: Colors.transparent),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide:
                                const BorderSide(color: Colors.transparent),
                          ),
                        ),
                      ),
                    ),
                    AppSpacing.height10,
                    const Divider(color: blackTextColor),
                    // List of Locations and their Communities.
                    Expanded(
                      child: ListView.builder(
                        itemCount: filteredLocations.length,
                        itemBuilder: (context, index) {
                          final location = filteredLocations[index];
                          final isExpanded = selectedLocation == location;
                          final communities =
                              locationCommunities[location] ?? [];

                          return Column(
                            children: [
                              Container(
                                color: whitishGrey,
                                child: ExpansionTile(
                                  key: ValueKey(location),
                                  title: Align(
                                    alignment: Alignment.center,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 35),
                                      child: Text(
                                        location,
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelMedium!
                                            .copyWith(color: white),
                                      ),
                                    ),
                                  ),
                                  initiallyExpanded: isExpanded,
                                  onExpansionChanged: (expanded) {
                                    SessionController().selectedLocation =
                                        location;
                                  },
                                  // Remove the expansion icon by providing an empty widget.
                                  trailing: const SizedBox.shrink(),
                                  tilePadding: EdgeInsets.zero,
                                  childrenPadding: EdgeInsets.zero,
                                  backgroundColor: whitishGrey,
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                  ),
                                  clipBehavior: Clip.none,
                                  children:
                                      communities.asMap().entries.map((entry) {
                                    final idx = entry.key;
                                    final community = entry.value;
                                    final isLastItem =
                                        idx == communities.length - 1;
                                    return Container(
                                      color: midnightBlueGray,
                                      child: Column(
                                        children: [
                                          ListTile(
                                            title: Center(
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 16.0),
                                                child: Text(
                                                  community,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelMedium!
                                                      .copyWith(
                                                        color: white,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                ),
                                              ),
                                            ),
                                            onTap: () {
                                              // context.read<HomePageBloc>().add(
                                              //       UpdateSearchParameters(
                                              //           selectedCommunity:
                                              //               community),
                                              //     );
                                              // context.go(Routes
                                              //     .homePage
                                              //     .path);
                                              SessionController()
                                                      .selectedComminity =
                                                  community;

                                              Navigator.pop(context);
                                              widget.refreshUI();
                                            },
                                            tileColor: Colors.transparent,
                                            contentPadding: EdgeInsets.zero,
                                          ),
                                          if (!isLastItem)
                                            const Divider(
                                              color: primaryColor,
                                              thickness: 0.2,
                                            ),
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
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
