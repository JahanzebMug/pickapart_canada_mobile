// ignore_for_file: must_be_immutable, use_build_context_synchronously

import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';

import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/helper/file_preview/file_preview_dia.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/vendor_parts_overview_data_caching.dart';
import 'package:picksapart/core/services/part_image_picker_helper.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/custom_text_field.dart';
import 'package:picksapart/di/features/common/injections_imports.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/bloc/part_listing_bloc/part_listing_bloc.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/shared/select_years.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/shared/part_update_select_category_vendor.dart';

import '../../../data/model/shared/vendor_all_parts_model.dart';
import '../../../domain/entities/shared/vendor_all_parts_entity.dart';

/// ============================================================================
/// Model for gallery/server thumbnails
/// ============================================================================
class _Thumb {
  final bool isLocal;
  final PlatformFile? file;
  final String? url;
  const _Thumb.local(this.file)
      : isLocal = true,
        url = null;
  const _Thumb.remote(this.url)
      : isLocal = false,
        file = null;
}

/// ============================================================================
/// UpdatePartsScreen
/// ============================================================================
class UpdatePartsScreen extends StatefulWidget {
  const UpdatePartsScreen({super.key});
  @override
  State<UpdatePartsScreen> createState() => _UpdatePartsScreenState();
}

class _UpdatePartsScreenState extends State<UpdatePartsScreen> {
  // ================= CONTROLLERS / STATE =================
  final TextEditingController wholeSalePrice = TextEditingController();
  final TextEditingController retialPrice = TextEditingController();
  final TextEditingController description = TextEditingController();
  final TextEditingController quantity = TextEditingController();

  final List<PlatformFile> pickedImages = [];
  PlatformFile? pickedPdf;

  PartEntity? partData;
  late final VendorSessionController session;

  /// URL of server-side QA PDF (fileName starts with Q_&_A_), if present.
  String? serverQAPdfUrl;

  List<_Thumb> _thumbs = [];
  int _selectedIndex = 0;

  static const double _thumbSize = 56.0;
  static const double _thumbGap = 8.0;

  /// QA checkbox: auto-checked when server PDF exists
  bool _viewQAChecked = false;

  /// Description mode: if checked => show part data description (read-only)
  /// if unchecked => let user write description
  bool _usePartDescription = true;

  // ================= LIFECYCLE =================
  @override
  void initState() {
    super.initState();
    session = VendorSessionController();
    partData = session.partData;

    wholeSalePrice.text = partData?.salePrice ?? "";
    retialPrice.text = partData?.retailPrice ?? "";
    description.text = partData?.description ?? "";
    quantity.text = partData?.quantity ?? "";

    serverQAPdfUrl = _extractQAPdfFromPartData();

    // 1) Auto-check QA if server PDF exists
    _viewQAChecked = (serverQAPdfUrl != null && serverQAPdfUrl!.isNotEmpty);

    // 2) Description behavior: default to show part data if it exists
    _usePartDescription = (partData?.description ?? '').isNotEmpty;

    _rebuildThumbs();
  }

  @override
  void dispose() {
    wholeSalePrice.dispose();
    retialPrice.dispose();
    description.dispose();
    quantity.dispose();
    super.dispose();
  }

  // ================= HELPERS: YEARS =================
  List<int> _extractYearsFromPartData() {
    try {
      final raw = partData?.year ?? '';
      if (raw.isEmpty) return [];
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((e) => e is Map ? e.values.first : e)
          .map((v) => int.tryParse(v.toString()) ?? 0)
          .where((y) => y > 0)
          .toList();
    } catch (_) {
      return [];
    }
  }

  String _formatYears(dynamic raw) {
    try {
      if (raw is List) {
        return raw.map((e) => e.toString()).join(", ");
      }
      if (raw is String && raw.isNotEmpty) {
        dynamic decoded;
        try {
          decoded = jsonDecode(raw);
        } catch (_) {
          decoded = null;
        }
        if (decoded is List) {
          final years = <String>[];
          for (final item in decoded) {
            if (item is Map && item.values.isNotEmpty) {
              years.add(item.values.first.toString());
            } else {
              years.add(item.toString());
            }
          }
          return years.join(", ");
        }
        final regex = RegExp(r'\b(19|20)\d{2}\b');
        final matches = regex.allMatches(raw).map((m) => m.group(0)!).toList();
        return matches.isNotEmpty ? matches.join(", ") : raw;
      }
      if (raw is Iterable) {
        return raw.map((e) => e.toString()).join(", ");
      }
      return raw?.toString() ?? "";
    } catch (_) {
      return raw?.toString() ?? "";
    }
  }

  // ================= HELPERS: PDFs =================
  String? _extractQAPdfFromPartData() {
    final images = partData?.image ?? [];
    if (images.isEmpty) return null;

    try {
      final found = images.firstWhere(
        (img) {
          final name = (img.fileName).toLowerCase();
          final path = (img.filePath).toLowerCase();
          return name.startsWith('q_&_a_') && path.endsWith('.pdf');
        },
        orElse: () => const PartImageModel(
          id: 0,
          partId: "",
          fileId: "",
          description: "",
          fileName: "",
          filePath: "",
          fileSize: 0,
          mediaType: "",
          uploaded: false,
          createdAt: "",
          updatedAt: "",
        ),
      );
      return (found.filePath).isNotEmpty ? found.filePath : null;
    } catch (_) {
      return null;
    }
  }

  // ================= HELPERS: THUMBS =================
  int _safeIndex(int i) {
    if (_thumbs.isEmpty) return 0;
    if (i < 0) return 0;
    if (i >= _thumbs.length) return _thumbs.length - 1;
    return i;
  }

  void _rebuildThumbs() {
    final nonPdfImages = (partData?.image ?? [])
        .where((img) => !img.filePath.toLowerCase().endsWith('.pdf'))
        .toList();

    final result = <_Thumb>[];
    if (pickedImages.isEmpty) {
      for (final img in nonPdfImages) {
        result.add(_Thumb.remote(img.filePath));
      }
    } else {
      for (final f in pickedImages) {
        result.add(_Thumb.local(f));
      }
    }

    setState(() {
      _thumbs = result;
      _selectedIndex = _safeIndex(_selectedIndex);
    });
  }

  void _removePicked(_Thumb t) {
    if (!t.isLocal || t.file == null) return;
    pickedImages.removeWhere((pf) => identical(pf, t.file));
    VendorSessionController().partsimages = pickedImages;
    _rebuildThumbs();
    setState(() => _selectedIndex = _safeIndex(_selectedIndex));
  }

  // ================= UI: PICKERS =================
  void _showPickOptionsDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text("Pick from Gallery",
                  style: AppTextStyle.bodyLargeBlack500),
              onTap: () {
                Navigator.pop(context);
                _pickImagesFromGallery();
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title:
                  Text("Take a Photo", style: AppTextStyle.bodyLargeBlack500),
              onTap: () {
                Navigator.pop(context);
                _pickImageFromCamera();
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImagesFromGallery() async {
    final newImages = await ImageFilePickerHelper.pickImagesFromGallery(
      currentCount: pickedImages.length,
      maxImages: 10,
      namePrefix: 'Part_img',
    );

    if (!mounted) return;

    if (newImages.isEmpty && pickedImages.length >= 10) {
      showMessageDialog(context, "Maximum of 10 images allowed.",
          isWarning: true);
      return;
    }

    setState(() {
      pickedImages.addAll(newImages);
      VendorSessionController().partsimages = pickedImages;
      _rebuildThumbs();
      if (_thumbs.isNotEmpty) _selectedIndex = _thumbs.length - 1;
    });
  }

  Future<void> _pickImageFromCamera() async {
    final newImage = await ImageFilePickerHelper.pickImageFromCamera(
      currentCount: pickedImages.length,
      maxImages: 10,
      namePrefix: 'Part_img',
    );

    if (!mounted) return;

    if (newImage == null) {
      if (pickedImages.length >= 10) {
        showMessageDialog(context, "Maximum of 10 images allowed.",
            isWarning: true);
      }
      return;
    }

    setState(() {
      pickedImages.add(newImage);
      VendorSessionController().partsimages = pickedImages;
      _rebuildThumbs();
      if (_thumbs.isNotEmpty) _selectedIndex = _thumbs.length - 1;
    });
  }

  Future<void> _pickPdfFile() async {
    final pdf = await ImageFilePickerHelper.pickPdfFile(namePrefix: 'Q_&_A');
    if (!mounted || pdf == null) return;
    setState(() {
      pickedPdf = pdf;
      VendorSessionController().selectedQARPdf = pdf;
      // keep serverQAPdfUrl unchanged; preview for server PDFs uses FilePreviewServiceDia
    });
  }

  // ================= UI: SECTIONS =================
  Widget _buildMainImage() {
    const double h = 220;
    const double r = 12;

    Widget child;
    if (_thumbs.isEmpty) {
      child = Center(
          child: Image.asset(AppImages.uploadImages, height: 60, width: 60));
    } else {
      final t = _thumbs[_selectedIndex];
      if (t.isLocal && t.file != null) {
        if (t.file!.bytes != null) {
          child = Image.memory(t.file!.bytes!, fit: BoxFit.cover);
        } else if (t.file!.path != null) {
          child = Image.file(File(t.file!.path!), fit: BoxFit.cover);
        } else {
          child = const SizedBox();
        }
      } else {
        child = CachedNetworkImage(
          imageUrl: t.url ?? '',
          fit: BoxFit.cover,
          placeholder: (_, __) =>
              const Center(child: SpinKitCircle(color: primaryColor)),
          errorWidget: (_, __, ___) =>
              Image.asset(AppImages.defaultImage, fit: BoxFit.cover),
        );
      }
    }

    return Container(
      height: h,
      width: double.infinity,
      decoration: customContainerDecoration(
        color: white,
        borderRadius: r,
        borderColor: primaryColor,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(child: child),
          Positioned(
            right: 12,
            top: 12,
            child: GestureDetector(
              onTap: _showPickOptionsDialog,
              child: Container(
                height: 44,
                width: 44,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: primaryColor,
                ),
                child: const Icon(Icons.add, color: white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThumbItem(int index) {
    final t = _thumbs[index];
    final isSelected = index == _selectedIndex;

    Widget imageChild;
    if (t.isLocal && t.file != null) {
      if (t.file!.bytes != null) {
        imageChild = Image.memory(t.file!.bytes!, fit: BoxFit.cover);
      } else if (t.file!.path != null) {
        imageChild = Image.file(File(t.file!.path!), fit: BoxFit.cover);
      } else {
        imageChild = const SizedBox();
      }
    } else {
      imageChild = CachedNetworkImage(
        imageUrl: t.url ?? '',
        fit: BoxFit.cover,
        placeholder: (_, __) =>
            const Center(child: SpinKitCircle(color: primaryColor)),
        errorWidget: (_, __, ___) =>
            Image.asset(AppImages.defaultImage, fit: BoxFit.cover),
      );
    }

    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Container(
        width: _thumbSize,
        height: _thumbSize,
        margin: const EdgeInsets.only(right: _thumbGap),
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: isSelected ? primaryColor : backgroundLight,
            width: isSelected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Positioned.fill(child: imageChild),
            if (t.isLocal)
              Positioned(
                top: 4,
                right: 4,
                child: InkWell(
                  onTap: () {
                    final removingSelected = index == _selectedIndex;
                    _removePicked(t);
                    if (removingSelected) {
                      setState(() =>
                          _selectedIndex = _safeIndex(_selectedIndex - 1));
                    }
                  },
                  child: Container(
                    height: 20,
                    width: 20,
                    decoration: const BoxDecoration(
                        color: primaryColor, shape: BoxShape.circle),
                    child:
                        const Icon(Icons.delete, size: 12, color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ================= QUALITY REPORT SECTION =================
  Widget _buildQualityReportSection() {
    final bool hasServerPdf =
        serverQAPdfUrl != null && serverQAPdfUrl!.isNotEmpty;

    return Card(
      surfaceTintColor: white,
      color: white,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: backgroundLight),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Padding(
        padding: AppSpacing.paddingH20V20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Quality Report", style: AppTextStyle.bodyLargeBlack600),
            AppSpacing.height10,
            // Auto-checked when server PDF exists; no auto-preview here now
            CheckboxListTile(
              value: _viewQAChecked,
              checkColor: white,
              activeColor: primaryColor,
              onChanged: (val) {
                setState(() => _viewQAChecked = val ?? false);
              },
              title: Text("View Quality Assurance Report",
                  style: AppTextStyle.bodyLargeBlack500),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),
            AppSpacing.height10,
            Row(
              children: [
                // Select PDF (for uploading a replacement/new QA)
                SizedBox(
                  height: 30,
                  child: ElevatedButton.icon(
                    onPressed: _pickPdfFile,
                    icon: const Icon(Icons.upload_file, size: 18, color: white),
                    label: const Text("Edit",
                        style: TextStyle(color: white, fontSize: 12)),
                    style:
                        ElevatedButton.styleFrom(backgroundColor: primaryColor),
                  ),
                ),
                AppSpacing.width10,
                // View PDF (green if available, gray disabled if not)
                SizedBox(
                  height: 30,
                  child: ElevatedButton.icon(
                    onPressed: hasServerPdf
                        ? () {
                            FilePreviewServiceDia.previewFile(
                              context: context,
                              fileUrl: serverQAPdfUrl!,
                              scaffoldMessenger: ScaffoldMessenger.of(context),
                            );
                          }
                        : null,
                    icon: const Icon(Icons.picture_as_pdf,
                        size: 18, color: white),
                    label: const Text(
                      "View PDF",
                      style: TextStyle(color: white, fontSize: 12),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          hasServerPdf ? primaryColor : Colors.grey.shade400,
                    ),
                  ),
                ),
              ],
            ),
            // NOTE: No filename text shown anymore (as requested)
          ],
        ),
      ),
    );
  }

  // ================= RESET FILTERS =================
  Future<void> resetFiltere() async {
    setState(() {
      session
        ..selectedCategory = ""
        ..selectedYear = []
        ..make = ""
        ..model = ""
        ..selectedPart = ""
        ..selectedSubPart = "";
    });

    if (serviceLocator.isRegistered<VendorPartsOverviewDataCache>()) {
      await serviceLocator<VendorPartsOverviewDataCache>().clear();
    }
  }

  // ================= BUILD =================
  @override
  Widget build(BuildContext context) {
    final yearsText = _formatYears(
        session.selectedYear.isEmpty ? partData?.year : session.selectedYear);

    return SafeArea(
      child: Scaffold(
        backgroundColor: backgroundLight,
        body: BlocConsumer<PartListingBloc, PartListingState>(
          listener: (context, state) {
            if (state is UpdatePartError) {
              showMessageDialog(context, state.message, isError: true);
            }

            if (state is UpdatePartLoaded) {
              final partsImages = List<PlatformFile>.from(
                  VendorSessionController().partsimages);
              if (VendorSessionController().selectedQARPdf != null) {
                partsImages.add(VendorSessionController().selectedQARPdf!);
              }
              context.read<PartListingBloc>().add(
                    UpdatePartsImagesEventEvent(
                      images: partsImages,
                      partId: state.partUpdateEntity.data?.partId ?? "",
                      inventoryId: state.partUpdateEntity.data?.inveId ?? "",
                      vendorId: state.partUpdateEntity.data?.vendId ?? "",
                    ),
                  );
            }

            if (state is AddPartsImagesError) {
              showMessageDialog(context, state.message, isError: true);
            }

            if (state is AddPartsImagesLoaded) {
              resetFiltere();

              context.pushNamed(Routes.vendorDashboardMain.name);
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  // ================= TOP BAR =================
                  Padding(
                    padding: AppSpacing.paddingV8,
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            resetFiltere();
                            Navigator.pop(context);
                          },
                          icon: Image.asset(
                            AppImages.singleBackBtn,
                            height: 20,
                            width: 20,
                            color: blackTextColor,
                          ),
                        ),
                        AppSpacing.width20,
                        Text("Back",
                            style: AppTextStyle.labelSmall
                                .copyWith(color: blackTextColor)),
                      ],
                    ),
                  ),

                  // ================= IMAGES =================
                  Padding(
                    padding: AppSpacing.paddingH10,
                    child: Card(
                      color: white,
                      surfaceTintColor: white,
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(color: backgroundLight),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Padding(
                        padding: AppSpacing.paddingH20V20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Edit Car Part",
                                style: AppTextStyle.bodyLargeBlack600),
                            AppSpacing.height20,
                            _buildMainImage(),
                            AppSpacing.height10,
                            if (_thumbs.isNotEmpty)
                              SizedBox(
                                height: _thumbSize + 14,
                                child: ListView.builder(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  scrollDirection: Axis.horizontal,
                                  itemCount: _thumbs.length,
                                  itemBuilder: (_, i) => _buildThumbItem(i),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  AppSpacing.height20,

                  // ================= CAR DETAILS =================
                  Padding(
                    padding: AppSpacing.paddingH10,
                    child: Card(
                      surfaceTintColor: white,
                      color: white,
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(color: backgroundLight),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Padding(
                        padding: AppSpacing.paddingH20V20,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text("Car Details",
                                    style: AppTextStyle.bodyLargeBlack600),
                                const Spacer(),
                                SizedBox(
                                  height: 30,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              SearchWithYearMultiSelect(
                                            refreshUI: () => setState(() {}),
                                          ),
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: white,
                                      surfaceTintColor: white,
                                      shape: RoundedRectangleBorder(
                                        side: const BorderSide(
                                            color: lightGrayBlue),
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                    ),
                                    child: Text("Edit",
                                        style: AppTextStyle.bodyLargeBlack50014
                                            .copyWith(fontSize: 12)),
                                  ),
                                )
                              ],
                            ),
                            AppSpacing.height20,
                            Container(
                              decoration: customContainerDecoration(
                                borderColor: Colors.grey[300]!,
                                borderRadius: 6,
                              ),
                              child: Padding(
                                padding: AppSpacing.paddingH20V20,
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Text("Year",
                                            style: AppTextStyle
                                                .montserratSemiBoldBlack12),
                                        const Spacer(),
                                        Expanded(
                                          child: Text(
                                            yearsText,
                                            textAlign: TextAlign.right,
                                            style: AppTextStyle
                                                .montserratSemi400Black12,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Padding(
                                      padding: AppSpacing.paddingV4,
                                      child: Divider(),
                                    ),
                                    Row(
                                      children: [
                                        Text("Make",
                                            style: AppTextStyle
                                                .montserratSemiBoldBlack12),
                                        const Spacer(),
                                        Expanded(
                                          child: Text(
                                            session.make.isEmpty
                                                ? partData?.make?.name ?? ""
                                                : session.make,
                                            textAlign: TextAlign.right,
                                            style: AppTextStyle
                                                .montserratSemi400Black12,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Padding(
                                      padding: AppSpacing.paddingV4,
                                      child: Divider(),
                                    ),
                                    Row(
                                      children: [
                                        Text("Model",
                                            style: AppTextStyle
                                                .montserratSemiBoldBlack12),
                                        const Spacer(),
                                        Expanded(
                                          child: Text(
                                            session.model.isEmpty
                                                ? partData?.partsModel?.name ??
                                                    ""
                                                : session.model,
                                            textAlign: TextAlign.right,
                                            style: AppTextStyle
                                                .montserratSemi400Black12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),

                  AppSpacing.height20,

                  // ================= CATEGORY =================
                  Padding(
                    padding: AppSpacing.paddingH10,
                    child: Card(
                      surfaceTintColor: white,
                      color: white,
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(color: backgroundLight),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Padding(
                        padding: AppSpacing.paddingH20V20,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text("Category",
                                    style: AppTextStyle.bodyLargeBlack600),
                                const Spacer(),
                                SizedBox(
                                  height: 30,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              PartUpdateSelectCategories(
                                            refreshUI: () => setState(() {}),
                                          ),
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: white,
                                      surfaceTintColor: white,
                                      shape: RoundedRectangleBorder(
                                        side: const BorderSide(
                                            color: lightGrayBlue),
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                    ),
                                    child: Text("Edit",
                                        style: AppTextStyle.bodyLargeBlack50014
                                            .copyWith(fontSize: 12)),
                                  ),
                                )
                              ],
                            ),
                            AppSpacing.height20,
                            Container(
                              decoration: customContainerDecoration(
                                borderColor: Colors.grey[300]!,
                                borderRadius: 6,
                              ),
                              child: Padding(
                                padding: AppSpacing.paddingH20V20,
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Text("Category",
                                            style: AppTextStyle
                                                .montserratSemiBoldBlack12),
                                        const Spacer(),
                                        Expanded(
                                          child: Text(
                                            "${session.selectedCategory.isEmpty ? partData?.inventory.inveClass : session.selectedCategory}",
                                            textAlign: TextAlign.right,
                                            style: AppTextStyle
                                                .montserratSemi400Black12,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Padding(
                                      padding: AppSpacing.paddingV4,
                                      child: Divider(),
                                    ),
                                    Row(
                                      children: [
                                        Text("Part",
                                            style: AppTextStyle
                                                .montserratSemiBoldBlack12),
                                        const Spacer(),
                                        Expanded(
                                          child: Text(
                                            "${session.selectedPart.isEmpty ? partData?.partName.name : session.selectedPart}",
                                            textAlign: TextAlign.right,
                                            style: AppTextStyle
                                                .montserratSemi400Black12,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Padding(
                                      padding: AppSpacing.paddingV4,
                                      child: Divider(),
                                    ),
                                    Row(
                                      children: [
                                        Text("Part Category",
                                            style: AppTextStyle
                                                .montserratSemiBoldBlack12),
                                        const Spacer(),
                                        Expanded(
                                          child: Text(
                                            "${session.selectedSubPart.isEmpty ? partData?.partCategory.name : session.selectedSubPart}",
                                            textAlign: TextAlign.right,
                                            style: AppTextStyle
                                                .montserratSemi400Black12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),

                  AppSpacing.height20,

                  // ================= PRICE =================
                  Padding(
                    padding: AppSpacing.paddingH10,
                    child: Card(
                      surfaceTintColor: white,
                      color: white,
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(color: backgroundLight),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Padding(
                        padding: AppSpacing.paddingH20V20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Price",
                                style: AppTextStyle.bodyLargeBlack600),
                            AppSpacing.height20,
                            Text("Sale Price",
                                style: AppTextStyle.montserratSemiBoldBlack12),
                            AppSpacing.height10,
                            CustomTextField(
                              hintText: "sale price",
                              controller: wholeSalePrice,
                              keyboardType: TextInputType.number,
                            ),
                            AppSpacing.height20,
                            Text("Retial Price",
                                style: AppTextStyle.montserratSemiBoldBlack12),
                            AppSpacing.height10,
                            CustomTextField(
                              hintText: "retail price",
                              controller: retialPrice,
                              keyboardType: TextInputType.number,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  AppSpacing.height20,

                  // ================= QUALITY REPORT =================
                  Padding(
                    padding: AppSpacing.paddingH10,
                    child: _buildQualityReportSection(),
                  ),

                  AppSpacing.height20,

                  // ================= QUANTITY & DESCRIPTION =================
                  Padding(
                    padding: AppSpacing.paddingH10,
                    child: Card(
                      surfaceTintColor: white,
                      color: white,
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(color: backgroundLight),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Padding(
                        padding: AppSpacing.paddingH20V20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text("Quantity",
                                      style: AppTextStyle
                                          .montserratSemiBoldBlack12),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: CustomTextField(
                                    hintText: "Quantity",
                                    controller: quantity,
                                    keyboardType: TextInputType.number,
                                  ),
                                ),
                              ],
                            ),
                            AppSpacing.height20,

                            // New logic: if checked → show part data desc
                            // if NOT checked → allow writing description
                            _usePartDescription
                                ? Row(
                                    children: [
                                      Expanded(
                                        child: Text("Description",
                                            style: AppTextStyle
                                                .montserratSemiBoldBlack12),
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: Container(
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: primaryColor
                                                    .withOpacity(0.5)),
                                            borderRadius:
                                                BorderRadius.circular(6),
                                            color: Colors.white,
                                          ),
                                          padding: const EdgeInsets.all(12),
                                          child: Text(
                                            (partData?.description ?? '')
                                                    .isNotEmpty
                                                ? partData!.description
                                                : "No description",
                                            style: AppTextStyle
                                                .montserratSemi400Black12,
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                : Row(
                                    children: [
                                      Expanded(
                                        child: Text("Description",
                                            style: AppTextStyle
                                                .montserratSemiBoldBlack12),
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: TextField(
                                          controller: description,
                                          minLines: 4,
                                          maxLines: 8,
                                          style: AppTextStyle
                                              .montserratSemiBoldGrey14N,
                                          keyboardType: TextInputType.multiline,
                                          decoration: InputDecoration(
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
                                              borderSide: const BorderSide(
                                                  color: primaryColor,
                                                  width: 1),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
                                              borderSide: const BorderSide(
                                                  color: primaryColor,
                                                  width: 1),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
                                              borderSide: const BorderSide(
                                                  color: primaryColor,
                                                  width: 1),
                                            ),
                                            hintText:
                                                "Write description here...",
                                            hintStyle: AppTextStyle
                                                .montserratSemiBoldGrey12N,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                            AppSpacing.height10,
                            Row(
                              children: [
                                Checkbox(
                                  checkColor: white,
                                  fillColor:
                                      MaterialStateProperty.resolveWith<Color?>(
                                    (states) {
                                      if (states
                                          .contains(MaterialState.selected)) {
                                        return primaryColor;
                                      }
                                      return Colors.transparent;
                                    },
                                  ),
                                  value: _usePartDescription,
                                  onChanged: (v) {
                                    setState(() {
                                      _usePartDescription = v ?? false;
                                      // If switching to "use part data", sync controller back
                                      if (_usePartDescription) {
                                        description.text =
                                            partData?.description ?? "";
                                      }
                                    });
                                  },
                                ),
                                Text("Use part data description",
                                    style: AppTextStyle.bodyLargeBlack500),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  AppSpacing.height20,

                  // ================= UPDATE BUTTON =================
                  Padding(
                    padding: AppSpacing.paddingH10,
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          final selectedYear =
                              VendorSessionController().selectedYear;
                          final yearList = selectedYear.isEmpty
                              ? _extractYearsFromPartData()
                              : selectedYear;

                          context.read<PartListingBloc>().add(
                                UpdatePartEvent(
                                    partId: partData?.partId ?? "",
                                    vendId: partData?.vendor.vendId ?? "",
                                    subVenId: partData?.subVenId ?? "",
                                    inveId: session.selectedCategoryId.isEmpty
                                        ? partData?.inveId ?? ""
                                        : session.selectedCategoryId,
                                    makeId: session.makeId.isEmpty
                                        ? partData?.makeId ?? ""
                                        : session.makeId,
                                    modelId: session.modelId.isEmpty
                                        ? partData?.modelId ?? ""
                                        : session.modelId,
                                    catId: session.selectedPartID.isEmpty
                                        ? partData?.catId ?? ""
                                        : session.selectedPartID,
                                    subCatId: session.selectedSubartID.isEmpty
                                        ? partData?.subCatId ?? ""
                                        : session.selectedSubartID,
                                    year: yearList,
                                    description: _usePartDescription
                                        ? (partData?.description ?? "")
                                        : description.text,
                                    salePrice: wholeSalePrice.text.isEmpty
                                        ? partData?.salePrice ?? ""
                                        : wholeSalePrice.text,
                                    retailPrice: retialPrice.text.isEmpty
                                        ? partData?.retailPrice ?? ""
                                        : retialPrice.text,
                                    quantity: quantity.text == ""
                                        ? partData?.quantity ?? ""
                                        : quantity.text),
                              );
                        },
                        icon: const Icon(Icons.edit, color: white, size: 20),
                        label: state is UpdatePartLoading ||
                                state is AddPartsImagesLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(color: white),
                              )
                            : const Text("UPDATE",
                                style: TextStyle(color: white, fontSize: 12)),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor),
                      ),
                    ),
                  ),

                  AppSpacing.height20,
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
