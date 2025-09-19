// ignore_for_file: must_be_immutable, unused_field, use_build_context_synchronously

import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/helper/file_preview/file_preview_dia.dart';
import 'package:picksapart/core/secrets/app_secrets.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/services/whatsapp_launcher.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/search_result_entity.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/bloc/home_page_bloc.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:url_launcher/url_launcher.dart';

class PartPreviewPage extends StatefulWidget {
  PartEntity part;
  PartPreviewPage({super.key, required this.part});

  @override
  State<PartPreviewPage> createState() => _PartPreviewPageState();
}

class _PartPreviewPageState extends State<PartPreviewPage> {
  String accID = MainBoxMixin.mainBox?.get(MainBoxKeys.accId.name) ?? "";
  bool isLoggedIn =
      MainBoxMixin.mainBox?.get(MainBoxKeys.isLogin.name) ?? false;
  bool _isChecked = false;
  late PageController _pageController;
  int _selectedImageIndex = 0;

  static const String googleApiKey = AppSecrets.GOOGLE_MAP_KEY;

  final TextEditingController _descriptionController = TextEditingController();

  List<ImageEntity> get nonPdfImages => widget.part.image
      .where((img) => !img.filePath.toLowerCase().endsWith('.pdf'))
      .toList();

  String formatYearData(dynamic yearData) {
    if (yearData is String) {
      try {
        final decoded = jsonDecode(yearData);
        if (decoded is List) {
          return decoded.map((item) => item.values.first.toString()).join(', ');
        }
      } catch (e) {
        return yearData;
      }
    }

    if (yearData is List) {
      return yearData.map((item) => item.values.first.toString()).join(', ');
    }

    return yearData.toString();
  }

  @override
  void initState() {
    _pageController = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String formattedYear = formatYearData(widget.part.year);
    String? accountType = MainBoxMixin.mainBox?.get(MainBoxKeys.type.name);

    return BaseLayout(
        isSingleChildScrollView: true,
        hasAppBar: true,
        isHomePAge: true,
        topColor: white,
        bottomColor: white,
        onBackPress: () {
          Navigator.pop(context);
        },
        child: Padding(
          padding: AppSpacing.paddingH10V10,
          child: Container(
            decoration: customContainerDecoration(
                borderColor: primaryColor, borderRadius: 6),
            child: BlocConsumer<HomePageBloc, HomePageState>(
              listener: (context, state) {
                if (state is SendPArtRequestLoaded) {
                  showMessageDialog(context, "Request sent successfully",
                      isWarning: false);
                } else if (state is SendPArtRequestError) {
                  showMessageDialog(context, state.message, isWarning: true);
                }
              },
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: Image.asset(AppImages.singleBackBtn,
                                height: 20, width: 20, color: blackTextColor)),
                        AppSpacing.width20,
                        Align(
                          child: Text(
                            "Back",
                            style: AppTextStyle.labelSmall
                                .copyWith(color: blackTextColor),
                          ),
                        ),
                      ],
                    ),
                    AppSpacing.height20,
                    Padding(
                      padding: AppSpacing.paddingH20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.directions_car,
                                color: black,
                              ),
                              AppSpacing.width20,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                      "$formattedYear, ${widget.part.manufacturer.name}, ${widget.part.carModel.name}",
                                      style: AppTextStyle.labelSmall),
                                  AppSpacing.height10,
                                  Text(widget.part.partName.name,
                                      style: AppTextStyle
                                          .montserratSemi400Black12),
                                ],
                              ),
                            ],
                          ),
                          const Padding(
                            padding: AppSpacing.paddingV12,
                            child: Divider(
                              color: black,
                            ),
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.description,
                                color: black,
                              ),
                              AppSpacing.width20,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text("Stock ID :",
                                          style: AppTextStyle.labelSmall),
                                      AppSpacing.width10,
                                      Text(widget.part.stockId,
                                          style: AppTextStyle.labelSmall),
                                    ],
                                  ),
                                  AppSpacing.height10,
                                  Row(
                                    children: [
                                      Text("Quantity Available :",
                                          style: AppTextStyle
                                              .montserratSemi400Black12),
                                      AppSpacing.width10,
                                      Text(widget.part.quantity,
                                          style: AppTextStyle
                                              .montserratSemi400Black12),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Padding(
                            padding: AppSpacing.paddingV12,
                            child: Divider(
                              color: black,
                            ),
                          ),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.local_fire_department,
                                color: black,
                              ),
                              AppSpacing.width20,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(widget.part.inventory?.inveClass ?? "",
                                        style: AppTextStyle.labelSmall),
                                    AppSpacing.height10,
                                    Text(widget.part.description,
                                        style: AppTextStyle
                                            .montserratSemi400Black12),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          /// ================================
                          AppSpacing.height20,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 230,
                                width: double.infinity,
                                decoration: customContainerDecoration(
                                  borderColor: primaryColor,
                                  borderRadius: 6,
                                ),
                                child: PageView.builder(
                                  controller: _pageController,
                                  itemCount: nonPdfImages.isNotEmpty
                                      ? nonPdfImages.length
                                      : 1,
                                  onPageChanged: (index) {
                                    setState(() {
                                      _selectedImageIndex = index;
                                    });
                                  },
                                  itemBuilder: (context, index) {
                                    if (nonPdfImages.isEmpty) {
                                      return Center(
                                        child: Image.asset(
                                          AppImages.uploadUserImage,
                                          height: 80,
                                          width: 80,
                                          fit: BoxFit.contain,
                                        ),
                                      );
                                    }

                                    return ClipRRect(
                                        borderRadius: BorderRadius.circular(6),
                                        child: CachedNetworkImage(
                                          imageUrl:
                                              nonPdfImages[index].filePath,
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                          placeholder: (context, url) =>
                                              const Center(
                                            child: SpinKitCircle(
                                              color: primaryColor,
                                            ),
                                          ),
                                          errorWidget: (context, url, error) =>
                                              const Icon(Icons.broken_image),
                                        ));
                                  },
                                ),
                              ),
                              const SizedBox(height: 10),
                              if (nonPdfImages.isNotEmpty &&
                                  _pageController.hasClients)
                                Center(
                                  child: SmoothPageIndicator(
                                    controller: _pageController,
                                    count: nonPdfImages.length,
                                    effect: ExpandingDotsEffect(
                                      activeDotColor: primaryColor,
                                      dotColor: Colors.grey.shade300,
                                      dotHeight: 6,
                                      dotWidth: 6,
                                    ),
                                  ),
                                )
                              else
                                const SizedBox
                                    .shrink(), // fallback if empty or not ready

                              AppSpacing.height20,
                              SizedBox(
                                //color: Colors.red,
                                child: Wrap(
                                  spacing: 6,
                                  runSpacing: 4,
                                  children: List.generate(nonPdfImages.length,
                                      (index) {
                                    final image = nonPdfImages[index];
                                    return GestureDetector(
                                      onTap: () {
                                        _pageController.animateToPage(
                                          index,
                                          duration:
                                              const Duration(milliseconds: 300),
                                          curve: Curves.easeInOut,
                                        );
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: _selectedImageIndex == index
                                                ? primaryColor
                                                : Colors.grey.shade300,
                                            width: 2,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(6),
                                        ),
                                        child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(6),
                                            child: CachedNetworkImage(
                                              imageUrl: image.filePath,
                                              width: 50,
                                              height: 50,
                                              fit: BoxFit.cover,
                                              placeholder: (context, url) =>
                                                  Container(
                                                width: 50,
                                                height: 50,
                                                alignment: Alignment.center,
                                                child: const SizedBox(
                                                  width: 16,
                                                  height: 16,
                                                  child: SpinKitCircle(
                                                    color: primaryColor,
                                                  ),
                                                ),
                                              ),
                                              errorWidget: (context, url,
                                                      error) =>
                                                  const Icon(Icons.broken_image,
                                                      size: 20),
                                            )),
                                      ),
                                    );
                                  }),
                                ),
                              ),
                            ],
                          ),
                          AppSpacing.height20,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Price :", style: AppTextStyle.inter500W14),
                              AppSpacing.height10,
                              Container(
                                height: 40,
                                width: double.infinity,
                                decoration: customContainerDecoration(
                                    color: lightGreen),
                                child: Center(
                                  child: Text(
                                      "C\$ ${widget.part.retailPrice.isEmpty ? "NA" : widget.part.retailPrice}",
                                      style: AppTextStyle.labelMediumGreen16),
                                ),
                              ),
                              accountType == AccountTypes.str ||
                                      accountType == null
                                  ? const SizedBox()
                                  : AppSpacing.height10,
                              accountType == AccountTypes.str ||
                                      accountType == null
                                  ? const SizedBox()
                                  : Text("Wholesale Price :",
                                      style: AppTextStyle.inter500W14),
                              accountType == AccountTypes.str ||
                                      accountType == null
                                  ? const SizedBox()
                                  : AppSpacing.height10,
                              accountType == AccountTypes.str ||
                                      accountType == null
                                  ? const SizedBox()
                                  : AppSpacing.height10,
                              accountType == AccountTypes.str ||
                                      accountType == null
                                  ? const SizedBox()
                                  : Container(
                                      height: 40,
                                      width: double.infinity,
                                      decoration: customContainerDecoration(
                                          color: lightGreen),
                                      child: Center(
                                        child: Text(
                                            "C\$ ${widget.part.salePrice.isEmpty ? "NA" : widget.part.salePrice}",
                                            style: AppTextStyle
                                                .labelMediumGreen16),
                                      ),
                                    ),
                              const Padding(
                                padding: AppSpacing.paddingV12,
                                child: Divider(
                                  color: appTheme,
                                ),
                              ),
                              Row(
                                children: [
                                  Checkbox(
                                      checkColor: white,
                                      activeColor: Colors.blue,
                                      value: _isChecked,
                                      onChanged: (bool? value) {
                                        setState(() {
                                          _isChecked = value ?? false;
                                        });

                                        if (_isChecked) {
                                          final pdf =
                                              widget.part.image.firstWhere(
                                            (image) => image.filePath
                                                .toLowerCase()
                                                .endsWith('.pdf'),
                                          );

                                          FilePreviewServiceDia.previewFile(
                                            context: context,
                                            fileUrl: pdf.filePath,
                                            scaffoldMessenger:
                                                ScaffoldMessenger.of(context),
                                          );
                                        }
                                      }),
                                  Text(
                                    "View Quality Assurance Report",
                                    style: AppTextStyle.inter500W14
                                        .copyWith(color: Colors.blue),
                                  ),
                                ],
                              ),
                              const Padding(
                                padding: AppSpacing.paddingV12,
                                child: Divider(
                                  color: appTheme,
                                ),
                              ),
                              Row(
                                children: [
                                  Text("Dealer :",
                                      style: AppTextStyle.labelSmall),
                                  Expanded(
                                    child: Text(
                                        widget.part.vendor.businessName ?? "NA",
                                        style: AppTextStyle.labelSmall),
                                  ),
                                ],
                              ),
                              AppSpacing.height10,
                              Text(widget.part.vendor.officialEmail ?? "NA",
                                  style: AppTextStyle.inter500W14),
                              AppSpacing.height10,
                              Row(
                                children: [
                                  const Icon(
                                    Icons.call,
                                    color: black,
                                  ),
                                  AppSpacing.width10,
                                  Expanded(
                                    child: Text(
                                        widget.part.vendor.officialPhone ??
                                            "NA",
                                        style: AppTextStyle.inter500W14),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Padding(
                            padding: AppSpacing.paddingV12,
                            child: Divider(
                              color: black,
                            ),
                          ),

                          Column(
                            children: [
                              Row(
                                children: [
                                  isLoggedIn
                                      ? Expanded(
                                          child: Container(
                                            width: 200,
                                            decoration:
                                                customContainerDecoration(
                                                    color: lightGreen,
                                                    shadowSpreadRadius: 1,
                                                    borderRadius: 1),
                                            child: Padding(
                                              padding: const EdgeInsets.all(4),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const Icon(
                                                    Icons.directions_car,
                                                  ),
                                                  TextButton(
                                                    onPressed: () async {
                                                      String vendorId =
                                                          widget.part.vendId;

                                                      context
                                                          .read<HomePageBloc>()
                                                          .add(
                                                              SendPartRequestEvent(
                                                            widget.part.partId,
                                                            vendorId,
                                                            accID,
                                                            "${widget.part.manufacturer.name}, ${widget.part.carModel.name}, ${widget.part.partName.name} is this still available ?",
                                                          ));
                                                    },
                                                    child: state
                                                            is SendPArtRequestLoading
                                                        ? const SizedBox(
                                                            height: 20,
                                                            width: 20,
                                                            child:
                                                                CircularProgressIndicator(
                                                              color:
                                                                  primaryColor,
                                                              strokeWidth: 2,
                                                            ),
                                                          )
                                                        : Text("Request Part",
                                                            style: AppTextStyle
                                                                .bodyLargeBlack50010),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                        )
                                      : const SizedBox(),
                                  isLoggedIn
                                      ? AppSpacing.width10
                                      : const SizedBox(),
                                  Expanded(
                                    child: Container(
                                      decoration: customContainerDecoration(
                                          color: lightGreen,
                                          shadowSpreadRadius: 1,
                                          borderRadius: 1),
                                      child: Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              Icons.call,
                                              color: Colors.black,
                                            ),
                                            TextButton(
                                              onPressed: () async {
                                                final Uri phoneUri = Uri(
                                                    scheme: 'tel',
                                                    path: widget.part.vendor
                                                            .officialPhone ??
                                                        '');
                                                if (await canLaunchUrl(
                                                    phoneUri)) {
                                                  await launchUrl(phoneUri);
                                                } else {
                                                  // Handle error
                                                }
                                              },
                                              child: Text("Contact Vendor",
                                                  style: AppTextStyle
                                                      .bodyLargeBlack50010),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              ///======
                              AppSpacing.height10,
                              Row(
                                children: [
                                  Expanded(
                                      child: Container(
                                          decoration: customContainerDecoration(
                                              color: lightGreen,
                                              shadowSpreadRadius: 1,
                                              borderRadius: 1),
                                          child: Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const Icon(
                                                    Icons.chat,
                                                    color: Colors.black,
                                                  ),
                                                  TextButton(
                                                    onPressed: () async {
                                                      // String vendorId =
                                                      //     widget.part.vendId;

                                                      debugPrint(
                                                          "Phone Number iS ${widget.part.vendor.officialPhone}");

                                                      // Future.microtask(() {
                                                      //   context
                                                      //       .read<
                                                      //           HomePageBloc>()
                                                      //       .add(
                                                      //           SetPartImpressionEvent(
                                                      //         accID,
                                                      //         SessionController()
                                                      //             .selectedPartID,
                                                      //         vendorId,
                                                      //         widget
                                                      //             .part
                                                      //             .vendor
                                                      //             .accId,
                                                      //         "Live Chat",
                                                      //         1,
                                                      //       ));
                                                      // });

                                                      launchWhatsApp(
                                                          widget.part.vendor
                                                                  .officialPhone ??
                                                              "",
                                                          // widget. part.vendor.officialPhone ?? "",

                                                          "${widget.part.manufacturer.name}, ${widget.part.carModel.name}, ${widget.part.partName.name} is this still available ?");
                                                    },
                                                    child: Text("Chat",
                                                        style: AppTextStyle
                                                            .bodyLargeBlack50010),
                                                  )
                                                ],
                                              )))),
                                  AppSpacing.width10,
                                  Expanded(
                                      child: Container(
                                    decoration: customContainerDecoration(
                                        color: lightGreen,
                                        shadowSpreadRadius: 1,
                                        borderRadius: 1),
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(Icons.location_on),
                                          AppSpacing.width10,
                                          TextButton(
                                            onPressed: () async {
                                              final lat = double.tryParse(
                                                  widget.part.vendor.lat ?? "");
                                              final long = double.tryParse(
                                                  widget.part.vendor.long ??
                                                      "");

                                              if (lat != null && long != null) {
                                                showDialog(
                                                  context: context,
                                                  builder: (context) =>
                                                      GoogleMapDialog(
                                                    latitude: lat,
                                                    longitude: long,
                                                  ),
                                                );
                                              } else {
                                                showMessageDialog(context,
                                                    "Invalid location data");
                                              }
                                            },
                                            child: Text("View On Map",
                                                style: AppTextStyle
                                                    .bodyLargeBlack50010
                                                // style: AppTextStyle
                                                //     .latoSemiBold16Med,
                                                ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ))
                                ],
                              ),
                              AppSpacing.height20,
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ));
  }
}

/// A separate widget that displays a Google Map.
class GoogleMapDialog extends StatelessWidget {
  final double latitude;
  final double longitude;

  const GoogleMapDialog({
    super.key,
    required this.latitude,
    required this.longitude,
  });

  @override
  Widget build(BuildContext context) {
    final CameraPosition initialPosition = CameraPosition(
      target: LatLng(latitude, longitude),
      zoom: 15,
    );

    return AlertDialog(
      backgroundColor: white,
      surfaceTintColor: white,
      insetPadding: const EdgeInsets.all(20),
      contentPadding: EdgeInsets.zero,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('Location'),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close),
          )
        ],
      ),
      content: SizedBox(
        width: 600,
        height: 400,
        child: GoogleMap(
          initialCameraPosition: initialPosition,
          markers: {
            Marker(
              markerId: const MarkerId('selected-location'),
              position: LatLng(latitude, longitude),
            )
          },
        ),
      ),
    );
  }
}
