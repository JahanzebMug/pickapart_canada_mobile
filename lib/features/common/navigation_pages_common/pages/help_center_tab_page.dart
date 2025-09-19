import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/extensions/build_context_extension.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_text_field.dart';
import 'package:picksapart/features/common/navigation_pages_common/pages/contact_us.dart';
import 'package:picksapart/features/common/navigation_pages_common/pages/faqs_page.dart';

class HelpCenterTabs extends StatefulWidget {
  const HelpCenterTabs({super.key});

  @override
  State<HelpCenterTabs> createState() => _HelpCenterTabsState();
}

class _HelpCenterTabsState extends State<HelpCenterTabs> {
  int selectedTab = 0; // 0 = FAQs, 1 = Contact Us
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      topColor: white,
      bottomColor: white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with back and title
          Container(
            height: 60,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Center(
                  child: Text(
                    "Help Center",
                    style: AppTextStyle.inter600W14Green.copyWith(fontSize: 16),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    context.pop(true);
                  },
                  child: Align(
                      alignment: Alignment.centerLeft,
                      child: Image.asset(
                        AppImages.singleBackBtn,
                        height: 20,
                        width: 20,
                      )),
                ),
              ],
            ),
          ),

          // Search Field

          Padding(
            padding: AppSpacing.paddingH20V10,
            child: CustomTextField(
              hintText: "Search",
              controller: _searchController,
              onChanged: (val) {
                setState(() {
                  _searchQuery = val;
                });
              },
            ),
          ),

          // Tab bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(child: _buildTabButton("FAQs", 0)),
                Expanded(child: _buildTabButton("Contact Us", 1)),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Content
          Expanded(
              child: selectedTab == 0
                  ? FaqsPage(searchQuery: _searchQuery)
                  : const ContactUs()),
        ],
      ),
    );
  }

  Widget _buildTabButton(String title, int index) {
    final isActive = selectedTab == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? primaryColor : Colors.transparent,
              width: 3,
            ),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            color: isActive ? primaryColor : Colors.black54,
          ),
        ),
      ),
    );
  }
}
