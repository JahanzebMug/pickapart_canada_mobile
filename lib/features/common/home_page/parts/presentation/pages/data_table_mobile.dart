// ignore_for_file: use_build_context_synchronously

import 'dart:async'; // for Timer & Overlay auto-hide
import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/services/whatsapp_launcher.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/search_result_entity.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/bloc/home_page_bloc.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/pages/loading_animation.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/pages/part_preview_page.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:url_launcher/url_launcher.dart';

class DataTableMobile extends StatefulWidget {
  const DataTableMobile({Key? key}) : super(key: key);

  @override
  State<DataTableMobile> createState() => _DataTableMobileState();
}

class _DataTableMobileState extends State<DataTableMobile> {
  String accType = "";

  final Map<int, PageController> _controllers = {}; // Pagination for images
  final ScrollController _scrollController = ScrollController();

  final List<PartEntity> _parts = [];
  final Set<String> _seenKeys = <String>{};

  int _pageNo = 1;
  static const int _pageLength = 10;

  bool _isInitialLoading = true;
  bool _isFetchingMore = false;
  bool _hasMore = true;

  final double _loadMoreThreshold = 200;

  // Centered "No more parts" overlay toast
  OverlayEntry? _noMoreOverlay;
  Timer? _noMoreTimer;
  bool _noMoreShowing = false;

  static const double _footerSpinnerSpace = 56;

  // NEW: track which card is currently sending "Request Part"
  String? _sendingKey;

  @override
  void initState() {
    super.initState();
    accType = MainBoxMixin.mainBox?.get(MainBoxKeys.type.name) ?? "";
    _scrollController.addListener(_onScroll);
    _fetchSearchResult(reset: true);
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    _noMoreTimer?.cancel();
    _noMoreOverlay?.remove();
    _scrollController.dispose();
    super.dispose();
  }

  PageController _getControllerForIndex(int index) {
    return _controllers.putIfAbsent(index, () => PageController());
  }

  String _keyFor(PartEntity p) => '${p.partId}_${p.vendId}';

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;

    // If user hits bottom & no more pages → show centered toast
    if (!_hasMore && position.pixels >= position.maxScrollExtent - 2) {
      _notifyNoMore();
      return;
    }

    if (!_hasMore || _isFetchingMore || _isInitialLoading) return;

    if (position.pixels >= position.maxScrollExtent - _loadMoreThreshold) {
      _fetchNextPage();
    }
  }

  void _notifyNoMore() {
    if (_noMoreShowing || !mounted) return;
    _noMoreShowing = true;

    _noMoreOverlay = OverlayEntry(
      builder: (context) => IgnorePointer(
        child: Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.8),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                "No more parts",
                style: TextStyle(color: Colors.white, fontSize: 13),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );

    final overlay = Overlay.of(context);
    overlay.insert(_noMoreOverlay!);

    _noMoreTimer?.cancel();
    _noMoreTimer = Timer(const Duration(milliseconds: 1500), () {
      _noMoreOverlay?.remove();
      _noMoreOverlay = null;
      _noMoreShowing = false;
    });
  }

  void _fetchNextPage() {
    if (_isFetchingMore || !_hasMore) return;

    setState(() => _isFetchingMore = true);

    // Nudge scroll so the footer spinner becomes visible immediately.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      final double target =
          _scrollController.position.maxScrollExtent + _footerSpinnerSpace;
      _scrollController.animateTo(
        target,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
      );
    });

    _pageNo += 1;
    _fetchSearchResult();
  }

  void _resetAndFetch() {
    setState(() {
      _pageNo = 1;
      _hasMore = true;
      _isFetchingMore = false;
      _isInitialLoading = true;
      _parts.clear();
      _seenKeys.clear();
      _sendingKey = null;

      _noMoreTimer?.cancel();
      _noMoreOverlay?.remove();
      _noMoreOverlay = null;
      _noMoreShowing = false;
    });
    _fetchSearchResult(reset: true);
  }

  void _fetchSearchResult({bool reset = false}) {
    context.read<HomePageBloc>().add(FetchSearchResultsEvent(
          pageNo: _pageNo,
          pageLength: _pageLength,
          makeId: SessionController().makeId,
          modelId: SessionController().modelId,
          year: SessionController().selectedYear,
          partId: SessionController().selectedPartID,
          subPartId: SessionController().selectedSubartID,
          inventoryClass: SessionController().selectedCategory,
          stateName: SessionController().selectedStatus,
          sortBy: SessionController().selectedSortBy,
          location: "",
          country: "",
          lat: SessionController().lat.toString(),
          long: SessionController().lang.toString(),
          disValue: SessionController().selectedDistance,
        ));
  }

  String formatYearData(dynamic yearData) {
    if (yearData is String) {
      try {
        final decoded = jsonDecode(yearData);
        if (decoded is List) {
          return decoded.map((item) => item.values.first.toString()).join(', ');
        }
      } catch (_) {
        return yearData;
      }
    }
    if (yearData is List) {
      return yearData.map((item) => item.values.first.toString()).join(', ');
    }
    return yearData.toString();
  }

  Future<void> _onPullToRefresh() async {
    _resetAndFetch();
    await Future.delayed(const Duration(milliseconds: 300));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomePageBloc, HomePageState>(
      listener: (context, state) {
        if (state is SearchResultsError) {
          _isFetchingMore = false;
          _isInitialLoading = false;
          _sendingKey = null; // ensure button stops if error during fetch
          showMessageDialog(context, state.message, isError: true);
          setState(() {}); // refresh to hide footer loader
        } else if (state is SendPArtRequestError) {
          _sendingKey = null; // stop the button loader
          showMessageDialog(context, state.message, isError: true);
          setState(() {});
        } else if (state is SendPArtRequestLoaded) {
          _sendingKey = null; // stop the button loader
          showMessageDialog(context, state.sendPartRequestEntity.message);
          Future.microtask(() {
            context.read<HomePageBloc>().add(SetPartImpressionEvent(
                  SessionController().accIDD,
                  SessionController().partIdd,
                  SessionController().vendorIdd,
                  SessionController().vendorAccIdc,
                  "Request Part",
                  1,
                ));
          });
          setState(() {});
        } else if (state is SearchResultsLoaded) {
          final List<PartEntity> newPage = state.searchResult.data.parts;

          if (_pageNo == 1) {
            _parts.clear();
            _seenKeys.clear();
          }

          for (final p in newPage) {
            final k = _keyFor(p);
            if (_seenKeys.add(k)) {
              _parts.add(p);
            }
          }

          _hasMore = newPage.length == _pageLength;
          _isInitialLoading = false;
          _isFetchingMore = false;

          if (mounted) setState(() {});
        }
      },
      child: BlocBuilder<HomePageBloc, HomePageState>(
        builder: (context, state) {
          // Full-screen shimmer on very first load
          if (_isInitialLoading) {
            return const SearchedItemShimmerLoading();
          }

          // Empty view + pull-to-refresh
          if (_parts.isEmpty) {
            return RefreshIndicator(
              onRefresh: _onPullToRefresh,
              child: ListView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  AppSpacing.height40,
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AppImages.noSearchFound,
                            height: 200, width: 200),
                        AppSpacing.height20,
                        Text(
                          "No Search Results Found",
                          style: AppTextStyle.bodyMediumGreen10
                              .copyWith(fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          // Normal list with footer loader
          return RefreshIndicator(
            onRefresh: _onPullToRefresh,
            child: ListView.builder(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              // Add bottom padding while fetching so spinner has room
              padding: EdgeInsets.only(
                top: 10,
                bottom: _isFetchingMore ? _footerSpinnerSpace : 10,
              ),
              itemCount: _parts.length + 1, // extra for footer
              itemBuilder: (context, index) {
                // Footer loader row
                if (index == _parts.length) {
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 150),
                    child: _isFetchingMore
                        ? const Padding(
                            padding: EdgeInsets.only(top: 8, bottom: 24),
                            child: Center(
                              child: SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: primaryColor,
                                ),
                              ),
                            ),
                          )
                        : SizedBox(height: _hasMore ? 0 : 60),
                  );
                }

                final part = _parts[index];
                final nonPdfImages = part.image
                    .where(
                        (img) => !img.filePath.toLowerCase().endsWith('.pdf'))
                    .toList();
                final controller = _getControllerForIndex(index);

                final keyForThisCard = _keyFor(part);
                final isSending = _sendingKey == keyForThisCard;

                return Padding(
                  padding: EdgeInsets.only(
                    bottom: index == _parts.length - 1 && !_hasMore ? 60 : 16,
                  ),
                  child: PartCard(
                    part: part,
                    accType: accType,
                    controller: controller,
                    nonPdfImages: nonPdfImages,
                    isSending: isSending, // NEW
                    onStartSending: () {
                      setState(() => _sendingKey = keyForThisCard);
                    }, // NEW
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// ---------------- PartCard & Actions ----------------

class PartCard extends StatelessWidget {
  final PartEntity part;
  final String accType;
  final PageController controller;
  final List<ImageEntity> nonPdfImages;

  // NEW: per-card sending state + callback
  final bool isSending;
  final VoidCallback onStartSending;

  const PartCard({
    super.key,
    required this.part,
    required this.accType,
    required this.controller,
    required this.nonPdfImages,
    required this.isSending,
    required this.onStartSending,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final vendorId = part.vendId;
        final accID = MainBoxMixin.mainBox?.get(MainBoxKeys.accId.name) ?? "";

        Future.microtask(() {
          context.read<HomePageBloc>().add(SetPartImpressionEvent(
                accID,
                part.partId,
                vendorId,
                part.vendor.accId,
                "Part Click",
                1,
              ));
        });

        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PartPreviewPage(part: part)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 0),
        padding: AppSpacing.paddingH20V20,
        decoration: customContainerDecoration(
          borderRadius: 12,
          borderColor: white,
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: PageView.builder(
                        controller: controller,
                        itemCount:
                            nonPdfImages.isNotEmpty ? nonPdfImages.length : 1,
                        itemBuilder: (context, imageIndex) {
                          return Center(
                            child: nonPdfImages.isNotEmpty
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: CachedNetworkImage(
                                      imageUrl:
                                          nonPdfImages[imageIndex].filePath,
                                      width: 80,
                                      height: 80,
                                      fit: BoxFit.cover,
                                      placeholder: (_, __) => const Center(
                                          child: SpinKitCircle(
                                              color: primaryColor)),
                                      errorWidget: (_, __, ___) =>
                                          Image.asset(AppImages.defaultImage),
                                    ),
                                  )
                                : Image.asset(AppImages.defaultImage),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 5),
                    nonPdfImages.isNotEmpty
                        ? SmoothPageIndicator(
                            controller: controller,
                            count: nonPdfImages.length,
                            effect: ExpandingDotsEffect(
                              activeDotColor: primaryColor,
                              dotColor: Colors.grey.shade300,
                              dotHeight: 6,
                              dotWidth: 6,
                            ),
                          )
                        : const SizedBox(),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                accType == AccountTypes.str || accType == ""
                                    ? "Price"
                                    : "R/Price",
                                style: AppTextStyle.montserratSemiBold11Normal,
                              ),
                              Text(
                                "C\$ ${part.retailPrice}",
                                style: AppTextStyle.labelMediumGreen16,
                              ),
                            ],
                          ),
                          const Spacer(),
                          accType == AccountTypes.str || accType == ""
                              ? const SizedBox()
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "W/Price",
                                      style: AppTextStyle
                                          .montserratSemiBold11Normal,
                                    ),
                                    Text(
                                      "C\$ ${part.salePrice}",
                                      style: AppTextStyle.labelMediumGreen16,
                                    ),
                                  ],
                                ),
                        ],
                      ),
                      AppSpacing.height6,
                      Text(
                        part.description,
                        style: AppTextStyle.bodyLargeBlack500,
                      ),
                      AppSpacing.height10,
                      Text(
                        " ${part.partName.name}",
                        style: AppTextStyle.bodySmall,
                      ),
                      AppSpacing.height10,
                      Row(
                        children: [
                          Image.asset(AppImages.location,
                              height: 20, width: 20),
                          AppSpacing.width10,
                          Text(
                            "${part.vendor.location}",
                            style: AppTextStyle.bodyLargeBlack500,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            AppSpacing.height10,
            PartCardActions(
              part: part,
              isSending: isSending, // NEW
              onStartSending: onStartSending, // NEW
            ),
          ],
        ),
      ),
    );
  }
}

class PartCardActions extends StatelessWidget {
  final PartEntity part;

  // NEW: show spinner & disable while sending for this card only
  final bool isSending;
  final VoidCallback onStartSending;

  const PartCardActions({
    super.key,
    required this.part,
    required this.isSending,
    required this.onStartSending,
  });

  @override
  Widget build(BuildContext context) {
    final vendorId = part.vendId;
    final accID = MainBoxMixin.mainBox?.get(MainBoxKeys.accId.name) ?? "";
    final isLoggedIn =
        MainBoxMixin.mainBox?.get(MainBoxKeys.isLogin.name) ?? false;

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // --- Request Part button with inline loader ---
        isLoggedIn
            ? ElevatedButton(
                onPressed: isSending
                    ? null
                    : () async {
                        // Mark this card as "sending" → spinner shows until bloc responds
                        onStartSending();

                        SessionController().accIDD = accID;
                        SessionController().partIdd = part.partId;
                        SessionController().vendorIdd = vendorId;
                        SessionController().vendorAccIdc = part.vendor.accId;

                        context.read<HomePageBloc>().add(
                              SendPartRequestEvent(
                                part.partId,
                                vendorId,
                                accID,
                                "${part.manufacturer.name}, ${part.carModel.name}, ${part.partName.name} is this still available ?",
                              ),
                            );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6)),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  minimumSize: const Size(80, 30),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: isSending
                    ? const SizedBox(
                        height: 14,
                        width: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        "Request Part",
                        style: AppTextStyle.bodyLargeBlack500
                            .copyWith(fontSize: 10, color: Colors.white),
                      ),
              )
            : const SizedBox(),

        AppSpacing.width10,

        // Chat
        ElevatedButton(
          onPressed: () async {
            launchWhatsApp(
              part.vendor.officialPhone ?? "",
              "${part.manufacturer.name}, ${part.carModel.name}, ${part.partName.name} is this still available ?",
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: mintGreen,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            minimumSize: const Size(80, 30),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(AppImages.livechat, height: 20, width: 20),
              const SizedBox(width: 4),
              Text(
                "Chat",
                style: AppTextStyle.bodyLargeBlack500
                    .copyWith(fontSize: 10, color: white),
              ),
            ],
          ),
        ),

        isLoggedIn ? AppSpacing.width10 : AppSpacing.width10,

        // Call
        ElevatedButton(
          onPressed: () async {
            final Uri phoneUri = Uri(
              scheme: 'tel',
              path: part.vendor.officialPhone ?? '',
            );
            if (await canLaunchUrl(phoneUri)) {
              await launchUrl(phoneUri);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: mintGreen,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            minimumSize: const Size(80, 30),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(AppImages.makecall, height: 20, width: 20),
              const SizedBox(width: 4),
              Text(
                isLoggedIn ? "Call" : "Contact Vendor",
                style: AppTextStyle.bodyLargeBlack500
                    .copyWith(fontSize: 10, color: white),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
