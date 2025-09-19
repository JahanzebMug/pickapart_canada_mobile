// listed_parts_dashboard_mobile.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_text_field.dart';
import 'package:picksapart/core/widgets/mobile/app_bar.dart';

// Shimmers
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/widget/shimmer/table_shimmer.dart';

// Entities
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/shared/vendor_all_parts_entity.dart';

// Bloc
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/bloc/part_listing_bloc/part_listing_bloc.dart';

// Table
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/all_parts/all_listed_part_data_table.dart';

// Cards
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/widget/item_container.dart';

class ListedPartsDashboardMobile extends StatefulWidget {
  const ListedPartsDashboardMobile({super.key});

  @override
  State<ListedPartsDashboardMobile> createState() =>
      _ListedPartsDashboardMobileState();
}

class _ListedPartsDashboardMobileState
    extends State<ListedPartsDashboardMobile> {
  // Filters (client-side)
  String selectedValue = 'Today';
  bool isDraftChecked = false;
  DateTime? startDate;
  DateTime? endDate;

  // Search
  final TextEditingController _searchController = TextEditingController();
  String searchQuery = "";

  // Pagination (UI is source of truth)
  int _page = 1;
  int _perPage = 10;

  // Keep last successful data for stable UI during paging
  VnedorAllPartsEntity? _lastData;

  // This screen uses the full listing (not overview)
  final bool _isOverview = false;

  @override
  void initState() {
    super.initState();
    _fetch(page: _page, perPage: _perPage);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _fetch({required int page, required int perPage}) {
    context.read<PartListingBloc>().add(
          FetchVendorListedPartsEvent(
            vendorId: VendorSessionController().vandorId,
            isOverview: _isOverview,
            perPage: perPage,
            page: page,
            pageUrl: "",
          ),
        );
  }

  String _safeVendorValue(
    VnedorAllPartsEntity? e,
    String Function(VendorEntity v) pick,
  ) {
    if ((e?.data.isNotEmpty ?? false)) {
      return pick(e!.data.first.vendor);
    }
    return "0";
  }

  // Clamp using effective total pages (derived from totalRecords when needed)
  void _onChangePage({
    required int nextPage,
    required int perPage,
    required int? totalPages,
    int? totalRecords,
  }) {
    int? effectiveTotalPages = totalPages;
    if ((effectiveTotalPages == null || effectiveTotalPages <= 0) &&
        totalRecords != null &&
        perPage > 0) {
      effectiveTotalPages = (totalRecords + perPage - 1) ~/ perPage;
      if (effectiveTotalPages <= 0) effectiveTotalPages = null;
    }

    final int last = (effectiveTotalPages == null || effectiveTotalPages <= 0)
        ? nextPage
        : effectiveTotalPages;
    final int clamped = nextPage.clamp(1, last);
    if (clamped == _page && perPage == _perPage) return;

    _page = clamped;
    _perPage = perPage;
    _fetch(page: _page, perPage: _perPage);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(
          onBackPressed: () {},
          isHomePage: true,
          isVendor: true,
          isShowNormalUserName: false,
        ),
        body: BlocConsumer<PartListingBloc, PartListingState>(
          listener: (context, state) {
            if (state is VendorListedPartsError) {
              showMessageDialog(context, state.message, isError: true);
            }

            if (state is VendorListedPartsLoaded) {
              // Keep latest snapshot for smooth UX
              _lastData = state.data;

              // DO NOT overwrite _page with backend currentPage (might be 0-based)
              // _page = state.data.currentPage;

              // Keep perPage in sync in case backend forces it
              _perPage = state.data.perPage;
            }
          },
          builder: (context, state) {
            // Spinner logic: first ever load vs any paging (next/prev)
            final bool isLoading = state is VendorListedPartsLoading &&
                _lastData == null; // initial
            final bool isPaginating = state is VendorListedPartsLoading &&
                _lastData != null; // any page change

            final VnedorAllPartsEntity? data =
                state is VendorListedPartsLoaded ? state.data : _lastData;

            final bool showShimmer = data == null && isLoading;

            final int? totalPagesFromApi =
                (data?.lastPage ?? 0) == 0 ? null : data?.lastPage;
            final int? totalRecords =
                (data?.total ?? 0) == 0 ? null : data?.total;

            // Derive effective total pages if API doesn't provide
            final int? effectiveTotalPages = totalPagesFromApi ??
                ((totalRecords != null && _perPage > 0)
                    ? ((totalRecords + _perPage - 1) ~/ _perPage)
                    : null);

            return BaseLayout(
              isSingleChildScrollView: true,
              firstFlex: 3,
              secondFlex: 3,
              topColor: mintGreen,
              bottomColor: mintGreen,
              child: Padding(
                padding: AppSpacing.paddingH20V20,
                child: Column(
                  children: [
                    // ===== KPI cards =====
                    Row(
                      children: [
                        Expanded(
                          child: ItemContainer(
                            t1: "Total Parts",
                            t2: _safeVendorValue(
                              data,
                              (v) => v.totalListing.toString(),
                            ),
                            t3: "",
                          ),
                        ),
                        AppSpacing.width10,
                        Expanded(
                          child: ItemContainer(
                            t1: "Requests",
                            t2: _safeVendorValue(
                              data,
                              (v) => v.totalListingRequested.toString(),
                            ),
                            t3: "",
                          ),
                        ),
                        AppSpacing.width10,
                        Expanded(
                          child: ItemContainer(
                            t1: "Clicks",
                            t2: _safeVendorValue(
                              data,
                              (v) => v.totalClikcs.toString(),
                            ),
                            t3: "",
                          ),
                        ),
                      ],
                    ),

                    // ===== Filters & Search =====
                    Padding(
                      padding: AppSpacing.paddingH10V20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Text(
                                "Filter",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: dark,
                                ),
                              ),
                            ],
                          ),
                          AppSpacing.height20,
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              _buildDateSelector(context, "Start Date",
                                  isStartDate: true),
                              const Spacer(),
                              _buildDateSelector(context, "End Date",
                                  isStartDate: false),
                            ],
                          ),
                          AppSpacing.height20,
                          CustomTextField(
                            controller: _searchController,
                            hintText: "Search Part by name, by unique number",
                            suffixIcon: const Icon(Icons.search),
                            onChanged: (value) {
                              setState(() {
                                searchQuery = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    AppSpacing.height10,

                    // ===== Table + Pagination =====
                    if (showShimmer)
                      const SizedBox(
                        height: 500,
                        child: OverviewPartsTableMobileShimmer(),
                      )
                    else
                      AllListedPartsTableMobile(
                        partListingResponse: data,
                        isLoading: isLoading,
                        searchQuery: searchQuery,
                        startDate: startDate,
                        endDate: endDate,

                        // Use local UI state for page/perPage to keep 1-based correctness
                        page: _page,
                        perPage: _perPage,
                        totalPages: effectiveTotalPages,
                        totalRecords: totalRecords,
                        isPaginating: isPaginating, // spinner on next & prev
                        onChangePage: (nextPage, perPage) {
                          _onChangePage(
                            nextPage: nextPage,
                            perPage: perPage,
                            totalPages: effectiveTotalPages,
                            totalRecords: totalRecords,
                          );
                        },
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ================ Date Selector (same UX as your version)
  Widget _buildDateSelector(BuildContext context, String label,
      {required bool isStartDate}) {
    DateTime? currentDate = isStartDate ? startDate : endDate;
    return GestureDetector(
      onTap: () async {
        final DateTime now = DateTime.now();
        final DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: currentDate ?? now,
          firstDate:
              isStartDate ? DateTime(2000) : (startDate ?? DateTime(2000)),
          lastDate: DateTime(2100),
          helpText: 'Select Date',
          cancelText: 'Cancel',
          confirmText: 'OK',
          builder: (context, child) {
            return Theme(
              data: ThemeData.light().copyWith(
                textTheme: const TextTheme(
                  bodyLarge: TextStyle(fontSize: 14),
                  labelLarge: TextStyle(fontSize: 14),
                  titleMedium: TextStyle(fontSize: 14),
                ),
                primaryColor: Colors.green,
                colorScheme: const ColorScheme.light(primary: primaryColor),
              ),
              child: child!,
            );
          },
        );

        if (pickedDate != null) {
          setState(() {
            if (isStartDate) {
              startDate = pickedDate;
              if (endDate != null && endDate!.isBefore(startDate!)) {
                endDate = null;
              }
            } else {
              endDate = pickedDate;
            }
          });
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          children: [
            const Icon(Icons.calendar_today, size: 16, color: Colors.black54),
            const SizedBox(width: 10),
            Text(
              currentDate != null
                  ? "${currentDate.day.toString().padLeft(2, '0')}/${currentDate.month.toString().padLeft(2, '0')}/${currentDate.year}"
                  : (isStartDate ? "Start Date" : "End Date"),
              style: const TextStyle(
                color: blackTextColor,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
