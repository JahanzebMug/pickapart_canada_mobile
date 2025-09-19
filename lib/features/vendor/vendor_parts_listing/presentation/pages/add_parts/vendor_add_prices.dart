import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/widgets/common/custom_text_field.dart';

class VendorAddPricesSection extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const VendorAddPricesSection(
      {Key? key, required this.onNext, required this.onBack})
      : super(key: key);

  @override
  State<VendorAddPricesSection> createState() => _VendorAddPricesSectionState();
}

class _VendorAddPricesSectionState extends State<VendorAddPricesSection> {
  TextEditingController wholeSalePrice = TextEditingController();
  TextEditingController retialPrice = TextEditingController();

  @override
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: customContainerDecoration(
          color: white, borderRadius: 12, borderColor: primaryColor),
      width: double.infinity,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Buttons
            Padding(
              padding: AppSpacing.paddingH20V20,
              child: Row(
                children: [
                  CustomButton(
                    text: "Back",
                    onPressed: () {
                      widget.onBack();
                    },
                    backgroundColor: dargrey.withOpacity(0.3),
                    borderColor: Colors.transparent,
                    textStyle: AppTextStyle.bodyLargeBlack500,
                    borderRadius: 6,
                  ),
                  const Spacer(),
                  CustomButton(
                    text: "Continue",
                    onPressed: () {
                      if (retialPrice.text.isNotEmpty) {
                        widget.onNext();
                      }
                    },
                    backgroundColor: retialPrice.text.isNotEmpty
                        ? primaryColor
                        : mintGreen.withOpacity(0.2),
                    borderColor:
                        retialPrice.text.isNotEmpty ? primaryColor : mintGreen,
                    textStyle: AppTextStyle.bodyLargeBlack500.copyWith(
                        color: retialPrice.text.isNotEmpty ? white : mintGreen),
                    icon: Icons.arrow_forward_ios,
                    borderRadius: 6,
                    iconSize: 15,
                    iconColor: retialPrice.text.isNotEmpty ? white : mintGreen,
                  ),
                ],
              ),
            ),
            AppSpacing.height10,
            Padding(
              padding: AppSpacing.paddingH20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Retail Price (C\$)",
                    style: AppTextStyle.labelMediumGrey14,
                  ),
                  AppSpacing.height10,
                  CustomTextField(
                    hintText: "Enter Amount",
                    controller: retialPrice,
                    keyboardType: TextInputType.number,
                    onChanged: (v) {
                      setState(() {
                        VendorSessionController().retialPrice = v;
                      });
                    },
                  ),
                  AppSpacing.height20,
                  Text(
                    "Wholesale Price (C\$)",
                    style: AppTextStyle.labelMediumGrey14,
                  ),
                  AppSpacing.height10,
                  CustomTextField(
                    hintText: "Enter Amount",
                    controller: wholeSalePrice,
                    keyboardType: TextInputType.number,
                    onChanged: (v) {
                      setState(() {
                        VendorSessionController().wholeSalePrice = v;
                      });
                    },
                  ),
                ],
              ),
            ),

            Padding(
              padding: AppSpacing.paddingV20,
              child: Center(
                child: Text(
                  "Note: Only business accounts will be able to see both prices, Non businesses will only see the “Retail Price",
                  style: AppTextStyle.labelMediumGrey14.copyWith(
                      color: darkred,
                      fontWeight: FontWeight.normal,
                      fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
