// ignore_for_file: must_be_immutable

// overview_part_table_mobile.dart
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

import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/shared/vendor_all_parts_entity.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/overview/overview_part_preview.dart';

class OverviewPartsTableMobile extends StatefulWidget {
  final VnedorAllPartsEntity? overviewEntity;

  // Pagination inputs
  final int page;
  final int perPage;
  final int? totalPages;
  final int? totalRecords;

  // Callback to fetch other pages
  final void Function(int nextPage, int perPage) onChangePage;

  // Optional: disable controls while a fetch is in-flight
  final bool isPaginating;

  const OverviewPartsTableMobile({
    super.key,
    required this.overviewEntity,
    required this.onChangePage,
    required this.totalRecords,
    required this.totalPages,
    required this.perPage,
    required this.page,
    this.isPaginating = false,
  });

  @override
  State<OverviewPartsTableMobile> createState() =>
      _OverviewPartsTableMobileState();
}

class _OverviewPartsTableMobileState extends State<OverviewPartsTableMobile> {
  final ScrollController _horizontalScrollController = ScrollController();

  @override
  void dispose() {
    _horizontalScrollController.dispose();
    super.dispose();
  }

  Widget _wrapWithTap(Widget cell, PartEntity part) {
    return InkWell(
      onTap: () {
        showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) => OverViewPartPreview(part: part),
        );
      },
      child: cell,
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<PartEntity> parts = widget.overviewEntity?.data ?? [];

    return Container(
      decoration: customContainerDecoration(borderRadius: 6),
      width: double.infinity,
      child: Padding(
        padding: AppSpacing.paddingH20V20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading
            Padding(
              padding: AppSpacing.paddingV12,
              child: Text(
                "Listed Parts",
                style: AppTextStyle.bodyLargeBlack500,
              ),
            ),
            AppSpacing.height20,

            // ── Horizontal table with its own scrollbar ───────────────
            ScrollbarTheme(
              data: ScrollbarThemeData(
                thumbColor: MaterialStateProperty.all(primaryColor),
                trackColor:
                    MaterialStateProperty.all(Colors.blue.withOpacity(0.3)),
                radius: const Radius.circular(8),
                thickness: MaterialStateProperty.all(8),
              ),
              child: Scrollbar(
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
                      _buildTableBody(parts),
                    ],
                  ),
                ),
              ),
            ),

            // ── Pagination bar (outside horizontal scroller) ──────────
            AppSpacing.height10,
            _pager(),
          ],
        ),
      ),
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
              _buildHeaderCell(title2: 'DATE'),
              _buildHeaderCell(title2: 'UIN'),
              _buildHeaderCell(title: "", title2: "PRODUCT IMAGE", title3: ""),
              _buildHeaderCell(title2: 'PRODUCT NAME'),
              _buildHeaderCell(title2: 'QUANTITY'),
              _buildHeaderCell(title2: 'CATEGORY'),
              _buildHeaderCell(title2: 'BRANCH NAME'),
              _buildHeaderCell(title2: 'WHOLESALE PRICE'),
              _buildHeaderCell(title2: 'RETAIL PRICE'),
              _buildHeaderCell(title2: 'ACTION', isAction: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTableBody(List<PartEntity> parts) {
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
      children: List.generate(parts.length, (i) {
        final part = parts[i];
        return TableRow(
          decoration: BoxDecoration(
            color: i.isEven ? white : lightGreenCol,
            border: const Border(
              bottom: BorderSide(color: Colors.grey, width: 0.5),
            ),
          ),
          children: [
            _wrapWithTap(_cellText(part.updatedAt.split('T').first), part),
            _wrapWithTap(_cellText(part.stockId), part),
            _wrapWithTap(_imagesCell(part), part),
            _wrapWithTap(_cellText(part.partName.name), part),
            _wrapWithTap(_cellText(part.quantity), part),
            _wrapWithTap(_cellText(part.partCategory.name), part),
            _wrapWithTap(_cellText(part.vendor.location), part),
            _wrapWithTap(_cellText(part.salePrice, isPrice: true), part),
            _wrapWithTap(_cellText(part.retailPrice, isPrice: true), part),
            _wrapWithTap(_actionsCell(part), part),
          ],
        );
      }),
    );
  }

  // ── Pagination bar (SAFE with derived total pages) ───────────────
  Widget _pager() {
    final int tr = widget.totalRecords ?? (widget.overviewEntity?.total ?? 0);

    // Force 1-based UI page
    final int uiPage = (widget.page <= 0) ? 1 : widget.page;
    final int perPage = widget.perPage;

    // If totalPages is missing/0, derive from records
    int tp = widget.totalPages ?? 0;
    if ((tp <= 0) && tr > 0 && perPage > 0) {
      tp = (tr + perPage - 1) ~/ perPage;
    }

    // Compute visible range
    final int start = tr == 0 ? 0 : ((uiPage - 1) * perPage) + 1;
    final int end =
        tr == 0 ? 0 : (uiPage * perPage > tr ? tr : uiPage * perPage);

    final bool canPrev = !widget.isPaginating && uiPage > 1;
    final bool canNext = !widget.isPaginating && (tp == 0 ? true : uiPage < tp);

    void goTo(int nextPage, int nextPerPage) {
      if (!widget.isPaginating) {
        // Guard against going past last when tp is known
        if (tp > 0 && nextPage > tp) nextPage = tp;
        if (nextPage < 1) nextPage = 1;
        widget.onChangePage(nextPage, nextPerPage);
      }
    }

    // compact icon buttons to avoid overflow
    final ButtonStyle compactIconBtn = IconButton.styleFrom(
      padding: EdgeInsets.zero,
      visualDensity: const VisualDensity(horizontal: -2, vertical: -2),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      minimumSize: const Size(32, 32),
    );

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        children: [
          // Info row (wrap to avoid overflow)
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 6,
            children: [
              Text(
                (tp > 0) ? 'Page $uiPage of $tp' : 'Page $uiPage',
                style: AppTextStyle.inter500W14,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              if (tr > 0)
                Text(
                  '• Showing $start–$end of $tr',
                  style: AppTextStyle.inter500W14,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              if (widget.isPaginating)
                const SizedBox(
                  height: 16,
                  width: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: primaryColor,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),

          // Controls (Prev | per-page | Next) — wrapped + compact
          Wrap(
            alignment: WrapAlignment.end,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 6,
            children: [
              IconButton(
                style: compactIconBtn,
                onPressed: canPrev ? () => goTo(uiPage - 1, perPage) : null,
                icon: const Icon(Icons.chevron_left),
                tooltip: 'Previous page',
              ),
              DropdownButton<int>(
                style: AppTextStyle.bodyLargeBlack50014,
                value: perPage,
                onChanged: widget.isPaginating
                    ? null
                    : (v) {
                        if (v != null && v != perPage) {
                          // reset to first page when page size changes
                          goTo(1, v);
                        }
                      },
                items: const [10, 20, 50, 100]
                    .map((n) =>
                        DropdownMenuItem(value: n, child: Text('$n / page')))
                    .toList(),
              ),
              IconButton(
                style: compactIconBtn,
                onPressed: canNext ? () => goTo(uiPage + 1, perPage) : null,
                icon: const Icon(Icons.chevron_right),
                tooltip: 'Next page',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCell({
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
            Text(title,
                style: AppTextStyle.montserratSemi400Black12,
                textAlign: TextAlign.center)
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
                : Text(title2,
                    style: AppTextStyle.montserratSemi400Black12,
                    textAlign: TextAlign.center)
          else
            const SizedBox(height: 20),
          AppSpacing.height2,
          if (title3.isNotEmpty)
            Text(title3,
                style: AppTextStyle.montserratSemi400Black12,
                textAlign: TextAlign.center)
          else
            const SizedBox(height: 20),
        ],
      ),
    );
  }

  // --- Cells --------------------------------------------------------
  Widget _cellText(String title, {bool isPrice = false, double height = 60}) {
    return SizedBox(
      height: height,
      child: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            title,
            style: AppTextStyle.inter500W14.copyWith(
              fontWeight: isPrice ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  static const List<String> _imgExts = [
    '.jpg',
    '.jpeg',
    '.png',
    '.gif',
    '.webp'
  ];

  Widget _imagesCell(PartEntity part) {
    final images = part.image.where((img) {
      final lower = img.filePath.toLowerCase();
      return _imgExts.any((ext) => lower.endsWith(ext));
    }).toList();

    if (images.isEmpty) {
      return SizedBox(
        height: 60,
        child: Padding(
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
        ),
      );
    }

    final int imageCount = images.length;
    final int displayCount = imageCount > 3 ? 3 : imageCount;

    return SizedBox(
      height: 60,
      child: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Row(
            children: [
              ...List.generate(displayCount, (index) {
                final url = images[index].filePath;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: CachedNetworkImage(
                      imageUrl: url,
                      height: 30,
                      width: 30,
                      fit: BoxFit.cover,
                      placeholder: (context, _) => Container(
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
                      errorWidget: (context, _, __) =>
                          const Icon(Icons.error, size: 16, color: Colors.red),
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

  Widget _actionsCell(PartEntity part) {
    return SizedBox(
      height: 60,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Row(
          children: [
            IconButton(
              onPressed: () {
                showDialog(
                  barrierDismissible: false,
                  context: context,
                  builder: (context) => OverViewPartPreview(part: part),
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
      ),
    );
  }
}
