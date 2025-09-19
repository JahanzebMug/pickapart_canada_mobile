

// all_listed_part_data_table.dart
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';

import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';

import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/all_parts/all_parts_overview.dart';
// Entity
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/shared/vendor_all_parts_entity.dart';

class AllListedPartsTableMobile extends StatefulWidget {
  final VnedorAllPartsEntity? partListingResponse;
  final bool isLoading;
  final String searchQuery;
  final DateTime? startDate;
  final DateTime? endDate;

  // Pagination props
  final int page;
  final int perPage;
  final int? totalPages;
  final int? totalRecords;
  final bool isPaginating;
  final void Function(int nextPage, int perPage) onChangePage;

  const AllListedPartsTableMobile({
    super.key,
    required this.partListingResponse,
    required this.isLoading,
    required this.searchQuery,
    required this.startDate,
    required this.endDate,
    required this.page,
    required this.perPage,
    required this.totalPages,
    required this.totalRecords,
    required this.isPaginating,
    required this.onChangePage,
  });

  @override
  State<AllListedPartsTableMobile> createState() =>
      _AllListedPartsTableMobileState();
}

class _AllListedPartsTableMobileState extends State<AllListedPartsTableMobile> {
  final ScrollController _horizontalScrollController = ScrollController();
  final ScrollController _verticalScrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final List<PartEntity> allParts = widget.partListingResponse?.data ?? [];
    final String query = widget.searchQuery.toLowerCase();

    // client-side filtered view (search/date)
    final List<PartEntity> parts;
    if (query.isNotEmpty) {
      parts = allParts.where((part) {
        final name = part.partName.name.toLowerCase();
        final uin = part.stockId.toLowerCase();
        return name.contains(query) || uin.contains(query);
      }).toList();
    } else if (widget.startDate != null || widget.endDate != null) {
      parts = allParts.where((part) {
        DateTime? partDate;
        try {
          partDate = DateTime.parse(part.inventory.createdAt);
        } catch (_) {}
        final matchStart = widget.startDate == null ||
            partDate?.isAfter(
                    widget.startDate!.subtract(const Duration(days: 1))) ==
                true;
        final matchEnd = widget.endDate == null ||
            partDate?.isBefore(widget.endDate!.add(const Duration(days: 1))) ==
                true;
        return matchStart && matchEnd;
      }).toList();
    } else {
      parts = allParts;
    }

    return Container(
      decoration: customContainerDecoration(borderRadius: 6),
      width: double.infinity,
      child: Padding(
        padding: AppSpacing.paddingH20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: AppSpacing.paddingV12,
              child: Text(
                "Listed Parts",
                style: AppTextStyle.bodyLargeBlack500,
              ),
            ),
            AppSpacing.height20,

            // Horizontal scroll wraps header+body, vertical scroll only for rows
            Scrollbar(
              controller: _horizontalScrollController,
              thumbVisibility: true,
              child: SingleChildScrollView(
                controller: _horizontalScrollController,
                scrollDirection: Axis.horizontal,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTableHeader(),
                    const Divider(height: 1, color: Colors.grey),
                    Scrollbar(
                      controller: _verticalScrollController,
                      thumbVisibility: true,
                      child: SingleChildScrollView(
                        controller: _verticalScrollController,
                        scrollDirection: Axis.vertical,
                        child: _buildTableBody(parts, allParts),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Pagination bar
            AppSpacing.height10,
            _pager(parts),
          ],
        ),
      ),
    );
  }

  // Pagination bar (safe, 1-based UI, spinner on next & prev)
  Widget _pager(List<PartEntity> filteredParts) {
    final e = widget.partListingResponse;

    // Prefer props from parent; fall back to entity if needed
    final int totalRecords =
        widget.totalRecords ?? e?.total ?? filteredParts.length;

    // Derive total pages when not provided
    int totalPages = widget.totalPages ??
        e?.lastPage ??
        (totalRecords == 0
            ? 1
            : ((totalRecords + widget.perPage - 1) ~/ widget.perPage));

    // Force 1-based UI page (no "0")
    final int uiPage = (widget.page <= 0) ? 1 : widget.page;

    final bool canPrev = !widget.isPaginating && uiPage > 1;
    final bool canNext = !widget.isPaginating && uiPage < totalPages;

    // Compact icon buttons to avoid overflow on small screens
    final ButtonStyle compactIconBtn = IconButton.styleFrom(
      padding: EdgeInsets.zero,
      visualDensity: const VisualDensity(horizontal: -2, vertical: -2),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      minimumSize: const Size(32, 32),
    );

    final perPageOptions = <int>{5, 10, 20, 50, 100, widget.perPage}.toList()
      ..sort();

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Page $uiPage of $totalPages • Records: $totalRecords',
              style: AppTextStyle.inter500W14,
            ),
            if (widget.isPaginating) ...[
              const SizedBox(width: 10),
              const SizedBox(
                height: 16,
                width: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: primaryColor,
                ),
              ),
            ]
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.end,
          spacing: 8,
          runSpacing: 6,
          children: [
            IconButton(
              style: compactIconBtn,
              onPressed: canPrev
                  ? () => widget.onChangePage(uiPage - 1, widget.perPage)
                  : null,
              icon: const Icon(Icons.chevron_left),
            ),
            DropdownButton<int>(
              style: AppTextStyle.bodyLargeBlack50014,
              value: perPageOptions.contains(widget.perPage)
                  ? widget.perPage
                  : null,
              hint: const Text('Rows / page'),
              onChanged: widget.isPaginating
                  ? null
                  : (v) {
                      if (v != null && v != widget.perPage) {
                        widget.onChangePage(1, v); // reset to first page
                      }
                    },
              items: perPageOptions
                  .map((n) =>
                      DropdownMenuItem(value: n, child: Text('$n / page')))
                  .toList(),
            ),
            IconButton(
              style: compactIconBtn,
              onPressed: canNext
                  ? () => widget.onChangePage(uiPage + 1, widget.perPage)
                  : null,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTableHeader() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: appTheme, width: 1.5),
          bottom: BorderSide(color: appTheme, width: 1.5),
        ),
        color: lightBlue,
      ),
      child: Table(
        columnWidths: const {
          0: FixedColumnWidth(100),
          1: FixedColumnWidth(100),
          2: FixedColumnWidth(170),
          3: FixedColumnWidth(150),
          4: FixedColumnWidth(100),
          5: FixedColumnWidth(100),
          6: FixedColumnWidth(150),
          7: FixedColumnWidth(150),
          8: FixedColumnWidth(150),
          9: FixedColumnWidth(150),
        },
        children: [
          TableRow(
            children: [
              _buildHeaderTable(title2: 'DATE'),
              _buildHeaderTable(title2: 'UIN'),
              _buildHeaderTable(title: "", title2: "PRODUCT IMAGE", title3: ""),
              _buildHeaderTable(title2: 'PRODUCT NAME'),
              _buildHeaderTable(title2: 'QUANTITY'),
              _buildHeaderTable(title2: 'CATEGORY'),
              _buildHeaderTable(title2: 'BRANCH NAME'),
              _buildHeaderTable(title2: 'WHOLESALE PRICE'),
              _buildHeaderTable(title2: 'RETAIL PRICE'),
              _buildHeaderTable(title2: 'ACTION', isAction: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTableBody(List<PartEntity> parts, List<PartEntity> sourceAll) {
    final rows = <TableRow>[];

    int sourceIndexFor(PartEntity p) {
      final idx = sourceAll.indexOf(p);
      if (idx != -1) return idx;
      return sourceAll.indexWhere(
        (e) => e.partId == p.partId && e.stockId == p.stockId,
      );
    }

    for (int i = 0; i < parts.length; i++) {
      final part = parts[i];
      final selectedIndex = sourceIndexFor(part);
      rows.add(
        TableRow(
          decoration: BoxDecoration(
            color: i % 2 == 0 ? white : lightGreenCol,
            border: const Border(
              bottom: BorderSide(color: Colors.grey, width: 0.5),
            ),
          ),
          children: [
            _wrapWithTap(
              _buildTabledataCell(
                title1: part.inventory.createdAt.split('T').first,
                part: part,
              ),
              part,
              selectedIndex,
            ),
            _wrapWithTap(
              _buildTabledataCell(title1: part.stockId, part: part),
              part,
              selectedIndex,
            ),
            _wrapWithTap(
              _buildTabledataCell(
                imageLegth: part.image.length,
                isPartImageSection: true,
                title1: part.image.isEmpty ? "NA" : "+${part.image.length}",
                part: part,
              ),
              part,
              selectedIndex,
            ),
            _wrapWithTap(
              _buildTabledataCell(title1: part.partName.name, part: part),
              part,
              selectedIndex,
            ),
            _wrapWithTap(
              _buildTabledataCell(title1: part.quantity, part: part),
              part,
              selectedIndex,
            ),
            _wrapWithTap(
              _buildTabledataCell(title1: part.partCategory.name, part: part),
              part,
              selectedIndex,
            ),
            _wrapWithTap(
              _buildTabledataCell(title1: part.vendor.location, part: part),
              part,
              selectedIndex,
            ),
            _wrapWithTap(
              _buildTabledataCell(
                title1: part.salePrice,
                isPrice: true,
                part: part,
              ),
              part,
              selectedIndex,
            ),
            _wrapWithTap(
              _buildTabledataCell(
                title1: part.retailPrice,
                isPrice: true,
                part: part,
              ),
              part,
              selectedIndex,
            ),
            _buildActionCell(part, selectedIndex),
          ],
        ),
      );
    }

    if (rows.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 20),
        child: Text(
          "No parts to display",
          style: AppTextStyle.bodyLargeBlack500,
        ),
      );
    }

    return Table(
      columnWidths: const {
        0: FixedColumnWidth(100),
        1: FixedColumnWidth(100),
        2: FixedColumnWidth(170),
        3: FixedColumnWidth(150),
        4: FixedColumnWidth(100),
        5: FixedColumnWidth(100),
        6: FixedColumnWidth(150),
        7: FixedColumnWidth(150),
        8: FixedColumnWidth(150),
        9: FixedColumnWidth(150),
      },
      border: TableBorder.all(color: Colors.transparent),
      children: rows,
    );
  }

  Widget _wrapWithTap(Widget cell, PartEntity part, int selectedIndex) {
    return InkWell(
      onTap: () {
        if (widget.partListingResponse == null) return;
        showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) => ListedPartsOveview(
            partListingResponse: widget.partListingResponse!,
            selectedIndex: selectedIndex < 0 ? 0 : selectedIndex,
          ),
        );
      },
      child: cell,
    );
  }

  Widget _buildActionCell(PartEntity part, int selectedIndex) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              if (widget.partListingResponse == null) return;
              showDialog(
                barrierDismissible: false,
                context: context,
                builder: (context) => ListedPartsOveview(
                  partListingResponse: widget.partListingResponse!,
                  selectedIndex: selectedIndex < 0 ? 0 : selectedIndex,
                ),
              );
            },
            icon: const Icon(Icons.remove_red_eye, color: blackTextColor),
          ),
          IconButton(
            onPressed: () {
              VendorSessionController().partData = part;
              context.pushNamed(Routes.partsUpdate.name);
            },
            icon: const Icon(Icons.edit, color: Colors.blue),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.delete, color: Colors.red),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderTable({
    String title = "",
    String title2 = "",
    String title3 = "",
    bool isAction = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title.isNotEmpty)
            Text(
              title,
              style: AppTextStyle.montserratSemi400Black12,
              textAlign: TextAlign.center,
            )
          else
            const SizedBox(height: 20),
          AppSpacing.height2,
          if (title2.isNotEmpty)
            isAction
                ? Row(
                    children: [
                      Text(title2,
                          style: AppTextStyle.montserratSemi400Black12),
                      AppSpacing.width20,
                      const Icon(Icons.more_vert, size: 20),
                    ],
                  )
                : Text(
                    title2,
                    style: AppTextStyle.montserratSemi400Black12,
                    textAlign: TextAlign.center,
                  )
          else
            const SizedBox(height: 20),
          AppSpacing.height2,
          if (title3.isNotEmpty)
            Text(
              title3,
              style: AppTextStyle.montserratSemi400Black12,
              textAlign: TextAlign.center,
            )
          else
            const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildTabledataCell({
    String title1 = "",
    bool isPartImageSection = false,
    int imageLegth = 0,
    bool isActionSection = false,
    bool isPrice = false,
    required PartEntity part,
  }) {
    final imageExtensions = ['.jpg', '.jpeg', '.png', '.gif', '.webp'];

    if (isPartImageSection) {
      final images = part.image.where((img) {
        final path = img.filePath.toLowerCase();
        return imageExtensions.any((ext) => path.endsWith(ext));
      }).toList();

      if (images.isEmpty) {
        return Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Image.asset(
              AppImages.combineImages,
              width: 50,
              height: 50,
              fit: BoxFit.contain,
            ),
          ),
        );
      }

      final int imageCount = images.length;
      final int displayCount = imageCount > 3 ? 3 : imageCount;

      return Padding(
        padding: const EdgeInsets.only(left: 20),
        child: SizedBox(
          height: 60,
          child: Center(
            child: Row(
              children: [
                ...List.generate(displayCount, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: CachedNetworkImage(
                        imageUrl: images[index].filePath,
                        height: 30,
                        width: 30,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          height: 30,
                          width: 30,
                          color: Colors.grey.shade200,
                          child: const Center(
                            child: SizedBox(
                              height: 12,
                              width: 12,
                              child: SpinKitCircle(color: primaryColor),
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) => const Icon(
                          Icons.error,
                          size: 16,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  );
                }),
                if (imageCount > 3)
                  Text('+${imageCount - 3}', style: AppTextStyle.inter500W14),
              ],
            ),
          ),
        ),
      );
    }

    return SizedBox(
      height: 60,
      child: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            title1,
            style: AppTextStyle.inter500W14.copyWith(
              fontWeight: isPrice ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
