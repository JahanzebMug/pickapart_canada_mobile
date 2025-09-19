import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/features/vendor/subscription_plan/presesntation/pages/annual_subscription.dart';
import 'package:picksapart/features/vendor/subscription_plan/presesntation/pages/monthly_subscription.dart';

class SubscriptionMainTabPage extends StatefulWidget {
  const SubscriptionMainTabPage({super.key});

  @override
  State<SubscriptionMainTabPage> createState() =>
      _SubscriptionMainTabPageState();
}

class _SubscriptionMainTabPageState extends State<SubscriptionMainTabPage>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _tabs = ['Monthly', 'Annually'];

  @override
  void initState() {
    _tabController = TabController(length: _tabs.length, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      topColor: white,
      bottomColor: white,
      // isSingleChildScrollView: true,
      child: Padding(
        padding: AppSpacing.paddingH20V20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Back Button
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Image.asset(
                    AppImages.singleBackBtn,
                    height: 20,
                    width: 20,
                    color: primaryColor,
                  ),
                ),
                AppSpacing.width20,
                Text(
                  "Back",
                  style: AppTextStyle.bodyLargeBlack50014,
                ),
              ],
            ),
            AppSpacing.height20,

            // Title
            Text(
              "Choose the Right Plan for You",
              style: AppTextStyle.montserratSemi600Black25,
            ),
            AppSpacing.height20,

            // Subtitle
            Text(
              "Instant tools. Flexible pricing. Grow your business your way",
              style: AppTextStyle.bodyLargeBlack50014,
            ),
            AppSpacing.height20,

            // Custom Styled TabBar
            Container(
                height: 48,
                padding:
                    const EdgeInsets.all(6), // outer padding for gray container
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TabBar(
                  controller: _tabController,
                  // ✅ Completely disables the underline
                  indicator: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(6)),
                  ),
                  // ✅ Override the default underline indicator
                  indicatorSize: TabBarIndicatorSize.tab,
                  overlayColor: MaterialStateProperty.all(Colors.transparent),
                  splashFactory: NoSplash.splashFactory,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.black54,
                  labelPadding: EdgeInsets.zero,
                  dividerColor: Colors
                      .transparent, // ✅ removes line between tabs in Material 3
                  tabs: _tabs.map((tab) {
                    return Tab(
                      child: Container(
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 8),
                        child:
                            Text(tab, style: AppTextStyle.bodyLargeBlack50014),
                      ),
                    );
                  }).toList(),
                )),

            AppSpacing.height20,

            // TabBarView
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  MonthlySubscriptionPage(),
                  AnnualSubscriptionPage()
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
