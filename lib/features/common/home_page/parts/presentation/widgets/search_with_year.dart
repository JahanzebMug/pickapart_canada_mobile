import 'package:flutter/material.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/widgets/select_makes_model.dart';

class SearchWithYear extends StatefulWidget {
  final Function refreshUI;
  const SearchWithYear({Key? key, required this.refreshUI}) : super(key: key);

  @override
  State<SearchWithYear> createState() => _SearchWithYearState();
}

class _SearchWithYearState extends State<SearchWithYear> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _allYears = [];
  List<String> _filteredYears = [];

  @override
  void initState() {
    super.initState();
    _generateYearList();
    _filteredYears = List.from(_allYears);
  }

  /// Generates a list of years from the current year down to 1900.
  void _generateYearList() {
    int currentYear = DateTime.now().year;
    for (int year = currentYear; year >= 1900; year--) {
      _allYears.add(year.toString());
    }
  }

  /// Filters the year list based on the query.
  void _filterYears(String query) {
    final results = _allYears.where((year) => year.contains(query)).toList();

    setState(() {
      _filteredYears = results;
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
            const Divider(
              color: primaryColor,
            ),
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
                          hintText: 'Search Year',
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
                        onChanged: _filterYears,
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _filteredYears.length,
                        itemBuilder: (context, index) {
                          final year = _filteredYears[index];
                          return Column(
                            children: [
                              ListTile(
                                title: Center(
                                  child: Text(
                                    year,
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium!
                                        .copyWith(color: white),
                                  ),
                                ),
                                onTap: () async {
                                  SessionController().selectedYear = year;

                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SelectMakesModel(
                                        refreshUI: widget.refreshUI,
                                      ),
                                    ),
                                  );
                                },
                              ),
                              const Divider(
                                color: blackTextColor,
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
          ],
        ),
      ),
    );
  }
}
