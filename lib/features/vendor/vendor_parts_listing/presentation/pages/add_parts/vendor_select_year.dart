// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_web.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';

class VendorSelectYearsSection extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;

  const VendorSelectYearsSection(
      {Key? key, required this.onNext, required this.onBack})
      : super(key: key);

  @override
  _VendorSelectYearsSectionState createState() =>
      _VendorSelectYearsSectionState();
}

class _VendorSelectYearsSectionState extends State<VendorSelectYearsSection> {
  late final List<int> allYears;
  late List<int> filteredYears;
  List<int> selectedYears = [];

  @override
  void initState() {
    super.initState();
    final int currentYear = DateTime.now().year;
    allYears =
        List.generate(currentYear - 1900 + 1, (index) => currentYear - index);
    filteredYears = List.from(allYears);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: customContainerDecoration(
          color: white, borderRadius: 12, borderColor: primaryColor),
      width: double.infinity,
      child: Padding(
        padding: AppSpacing.paddingH20V20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CustomButton(
                  text: "Back",
                  onPressed: () {
                    widget.onBack();
                  },
                  backgroundColor: dargrey.withOpacity(0.3),
                  borderColor: transparent,
                  textStyle: AppTextStyle.bodyLargeBlack500,
                  borderRadius: 6,
                ),
                const Spacer(),
                CustomButton(
                  text: "Next",
                  onPressed: () {
                    if (selectedYears.isNotEmpty) {
                      VendorSessionController().selectedYear = selectedYears;
                      widget.onNext();
                    }
                  },
                  backgroundColor: selectedYears.isEmpty
                      ? mintGreen.withOpacity(0.2)
                      : primaryColor,
                  borderColor: selectedYears.isEmpty ? mintGreen : primaryColor,
                  textStyle: AppTextStyle.bodyLargeBlack500.copyWith(
                      color: selectedYears.isEmpty ? mintGreen : white),
                  icon: Icons.arrow_forward_ios,
                  iconSize: 15,
                  borderRadius: 6,
                  iconColor: selectedYears.isEmpty ? mintGreen : white,
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Divider(
                color: lightGray,
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(
                vertical: 10,
              ),
              height: 30,
              decoration: BoxDecoration(
                color: lightGray,
                borderRadius: BorderRadius.circular(6),
              ),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    filteredYears = allYears
                        .where((year) => year.toString().contains(value))
                        .toList();
                  });
                },
                cursorColor: dargrey,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: lightGray,
                  hintText: AppLabelsWeb.search,
                  hintStyle: AppTextStyle.bodyLargeBlack500.copyWith(
                      color: Colors.grey[300], fontWeight: FontWeight.w400),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: Colors.grey[300],
                    size: 18,
                  ),
                  suffixIcon: IconButton(
                    icon: Image.asset(
                      AppImages.filter,
                      height: 40,
                      width: 40,
                    ),
                    onPressed: () {},
                  ),
                ),
                style: AppTextStyle.bodyLargeBlack500,
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: filteredYears.length,
                itemBuilder: (context, index) {
                  final year = filteredYears[index];
                  final bool isSelected = selectedYears.contains(year);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          selectedYears.remove(year);
                        } else {
                          selectedYears.add(year);
                        }
                        // Optionally update the session controller immediately.
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      decoration: customContainerDecoration(
                        color: lightGray,
                        borderRadius: 6,
                        borderColor: isSelected
                            ? primaryColor.withOpacity(0.4)
                            : lightBlue,
                      ),
                      child: Padding(
                        padding: AppSpacing.paddingH10V15,
                        child: Row(
                          children: [
                            isSelected
                                ? Image.asset(
                                    AppImages.checkgreen,
                                    height: 20,
                                    width: 20,
                                  )
                                : Image.asset(
                                    AppImages.check,
                                    height: 20,
                                    width: 20,
                                  ),
                            AppSpacing.width20,
                            Text(
                              year.toString(),
                              style: AppTextStyle.bodyLargeBlack500,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
