// // ignore_for_file: avoid_print, must_be_immutable, unused_local_variable

// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/notification_service.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/constant/app_currency.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/mobile/app_bar.dart';
import 'package:picksapart/core/widgets/mobile/drawer.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/bloc/home_page_bloc.dart';
import 'package:picksapart/features/common/home_page/parts/presentation/pages/auto_parts_section.dart';
import 'package:picksapart/features/common/home_page/tyres/presentation/pages/tyres_section.dart';

class HomePageMobile extends StatefulWidget {
  const HomePageMobile({super.key});

  @override
  State<HomePageMobile> createState() => _HomePageMobileState();
}

class _HomePageMobileState extends State<HomePageMobile>
    with SingleTickerProviderStateMixin {
  final TextEditingController barcodeTextController = TextEditingController();
  final NotificationServices _notif = NotificationServices();
  String vinManualValue = "";
  late final String iSVendor;
  late final SessionController session;
  late final TabController _tabController;
  String selectedTyreSize = "";
  String selectedTyreBrand = "";

  @override
  void initState() {
    super.initState();

    // Start FCM streams
    _notif.fireBaseInit();
    _notif.setupInteractMessage();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _notif.requestNotification(context);
    });

    isUserLoggedInConst =
        MainBoxMixin.mainBox?.get(MainBoxKeys.isLogin.name) ?? false;
    iSVendor = MainBoxMixin.mainBox?.get(MainBoxKeys.type.name) ?? "";
    session = SessionController();
    barcodeTextController.text = session.vinNumberBarcode;
    vinManualValue = session.vinNumberBarcode;
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(
        const AssetImage(AppImages.findPartsBanner), context); // ✅ Safe here
  }

  void refreshUI() {
    setState(() {
      barcodeTextController.text = session.vinNumberBarcode;
      vinManualValue = session.vinNumberBarcode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomePageBloc, HomePageState>(
      listener: (context, state) {
        if (state is ScanVinNumberLoaded) {
          final vinData = state.vinScanEntity.basic;
          session.selectedYear = vinData.year;
          session.make = vinData.make;
          session.model = vinData.model;
          refreshUI();
        } else if (state is ScanVinNumberError) {
          showMessageDialog(context, state.message, isError: true);
        }
      },
      builder: (context, state) {
        final isLoading = state is ScanVinNumberLoading;

        return SafeArea(
          child: Scaffold(
            backgroundColor: mintGreen,
            appBar: CustomAppBar(
              refreshUI: refreshUI,
              onBackPressed: () {
                context.pushReplacementNamed(Routes.home.name);
              },
              isHomePage: true,
              isVendor: iSVendor == AccountTypes.vendor,
              isShowNormalUserName: true,
            ),
            drawer: const SideDrawer(),
            body: SingleChildScrollView(
              child: Padding(
                padding: AppSpacing.paddingH20V20,
                child: Column(
                  children: [
                    _buildBannerSection(),
                    AppSpacing.height20,
                    Card(
                      color: mintGreen,
                      surfaceTintColor: mintGreen,
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Padding(
                        padding: AppSpacing.paddingH20V20,
                        child: Column(
                          children: [
                            Container(
                              height: 44,
                              decoration: BoxDecoration(
                                color: lightGreen,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: TabBar(
                                controller: _tabController,
                                indicator: BoxDecoration(
                                  color: white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                indicatorSize: TabBarIndicatorSize.tab,
                                indicatorPadding: const EdgeInsets.all(4),
                                labelColor: blackTextColor,
                                unselectedLabelColor: blackTextColor,
                                labelStyle: AppTextStyle.bodyLargeBlack50014,
                                unselectedLabelStyle:
                                    AppTextStyle.bodyLargeBlack50014,
                                dividerColor: Colors.transparent,
                                dividerHeight: 0,
                                tabs: const [
                                  Tab(text: 'Auto Parts'),
                                  Tab(text: 'Tyres'),
                                ],
                              ),
                            ),
                            AppSpacing.height20,
                            if (_tabController.index == 0) ...[
                              AutoPartsSection(
                                session: session,
                                isLoading: isLoading,
                                vinController: barcodeTextController,
                                refreshUI: refreshUI,
                                onVinChanged: (v) =>
                                    setState(() => vinManualValue = v),
                              ),
                            ] else ...[
                              TyresSection(
                                session: session,
                                refreshUI: refreshUI,
                              ),
                            ],
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBannerSection() => Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(
              AppImages.findPartsBanner,
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: AppSpacing.paddingH20V20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("North America's Largest\nAuto Parts Hub",
                    style: AppTextStyle.labelMedium),
                AppSpacing.height10,
                Text(AppLabelMobile.searchForThePart,
                    style: AppTextStyle.bodyLargeWhite600),
              ],
            ),
          ),
        ],
      );
}
