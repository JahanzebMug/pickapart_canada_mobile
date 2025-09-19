//=========================== Vendor Dashboard (Mobile) ===========================

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/services/notification_service.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/mobile/app_bar.dart';

// ENTITY
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/shared/vendor_all_parts_entity.dart';

// BLOC
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/bloc/part_listing_bloc/part_listing_bloc.dart';

// WIDGETS
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/overview/overview_part_table_mobile.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/all_parts/total_click_graph_mobile.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/all_parts/total_listed_category_graph_mobile.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/overview/total_impression_graph_mobile.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/widget/item_container.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/widget/listed_by_cat_graph_shimmer.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/widget/shimmer/table_shimmer.dart';

class VendorDashboardMobile extends StatefulWidget {
  const VendorDashboardMobile({super.key});

  @override
  State<VendorDashboardMobile> createState() => _VendorDashboardMobileState();
}

class _VendorDashboardMobileState extends State<VendorDashboardMobile> {
  //=========================== Fields ===========================
  final NotificationServices _notif = NotificationServices();
  int _page = 1;
  int _perPage = 10;

  VnedorAllPartsEntity? _lastData;
  final bool _isOverview = true;

  int totalVendorAccount = 0;

  //=========================== Init ===========================
  @override
  void initState() {
    super.initState();

    // FCM listeners
    _notif.fireBaseInit();
    _notif.setupInteractMessage();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _notif.requestNotification(context);
    });

    totalVendorAccount =
        MainBoxMixin.mainBox?.get(MainBoxKeys.totalVendorAccount.name) ?? 0;

    _fetch(page: _page, perPage: _perPage);
  }

  //=========================== Data Fetch ===========================
  void _fetch({required int page, required int perPage}) {
    debugPrint("VVVVVVEEEENDOR ID IS ${VendorSessionController().vandorId}");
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

  //=========================== Helpers ===========================
  String _safeVendorValue(
    VnedorAllPartsEntity? e,
    String Function(VendorEntity v) pick,
  ) {
    if ((e?.data.isNotEmpty ?? false)) {
      return pick(e!.data.first.vendor);
    }
    return "0";
  }

  // Clamp with effective total pages (derived from totalRecords if needed)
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

  //=========================== UI ===========================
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
              _lastData = state.data;

              _perPage = state.data.perPage;
            }
          },
          builder: (context, state) {
            final bool isLoading =
                state is VendorListedPartsLoading && _lastData == null;
            final bool isPaginating =
                state is VendorListedPartsLoading && _lastData != null;

            final VnedorAllPartsEntity? data =
                state is VendorListedPartsLoaded ? state.data : _lastData;
            VendorSessionController().vendorAllvartsEntity = data;
            final bool showShimmer = data == null && isLoading;

            final int? totalPagesFromApi =
                (data?.lastPage ?? 0) == 0 ? null : data?.lastPage;
            final int? totalRecords =
                (data?.total ?? 0) == 0 ? null : data?.total;

            // derive effective total pages if not provided
            final int? effectiveTotalPages = totalPagesFromApi ??
                ((totalRecords != null && _perPage > 0)
                    ? ((totalRecords + _perPage - 1) ~/ _perPage)
                    : null);

            final impressions = data?.data
                    .expand((p) => p.impression)
                    .toList(growable: false) ??
                const <ImpressionEntity>[];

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
                    //=========================== Top Cards ===========================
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
                        AppSpacing.width20,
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
                      ],
                    ),
                    AppSpacing.height10,
                    Row(
                      children: [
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
                        AppSpacing.width20,
                        Expanded(
                          child: ItemContainer(
                            t1: "Accounts",
                            t2: totalVendorAccount.toString(),
                            t3: "",
                          ),
                        ),
                      ],
                    ),

                    //=========================== Charts ===========================
                    RepaintBoundary(
                      key: const ValueKey('impression_chart'),
                      child: SyncfusionChartMobileWidget(
                        impressions: impressions,
                        margin: const EdgeInsets.symmetric(
                          horizontal: 2,
                          vertical: 20,
                        ),
                      ),
                    ),
                    RepaintBoundary(
                      key: const ValueKey('clicks_chart'),
                      child: TotalClicksGraphMobile(impressions: impressions),
                    ),
                    AppSpacing.height20,

                    //=========================== Listed by Category ===========================
                    if (showShimmer)
                      const TotalListedCategoryMobileShimmer()
                    else if (data != null)
                      TotalListedCategoryMobile(parts: data.data)
                    else
                      const SizedBox.shrink(),
                    AppSpacing.height10,

                    //=========================== Table + Pagination ===========================
                    if (showShimmer)
                      const SizedBox(
                        height: 300,
                        child: OverviewPartsTableMobileShimmer(),
                      )
                    else if (data != null)
                      OverviewPartsTableMobile(
                        overviewEntity: data,
                        page: _page, // use local UI state
                        perPage: _perPage,
                        totalPages: effectiveTotalPages,
                        totalRecords: totalRecords,
                        isPaginating:
                            isPaginating, // shows spinner for next & prev
                        onChangePage: (nextPage, perPage) {
                          _onChangePage(
                            nextPage: nextPage,
                            perPage: perPage,
                            totalPages: effectiveTotalPages,
                            totalRecords: totalRecords,
                          );
                        },
                      )
                    else
                      const SizedBox.shrink(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
