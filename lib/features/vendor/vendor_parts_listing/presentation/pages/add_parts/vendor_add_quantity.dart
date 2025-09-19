import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/widgets/common/custom_text_field.dart';

class VendorAddQuantity extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const VendorAddQuantity(
      {Key? key, required this.onNext, required this.onBack})
      : super(key: key);

  @override
  State<VendorAddQuantity> createState() => _VendorAddQuantityState();
}

class _VendorAddQuantityState extends State<VendorAddQuantity> {
  TextEditingController quantityController = TextEditingController();

  @override
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: customContainerDecoration(
          color: white, borderRadius: 12, borderColor: primaryColor),
      width: double.infinity,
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
                    if (quantityController.text.isNotEmpty) {
                      widget.onNext();
                    }
                  },
                  backgroundColor: quantityController.text.isNotEmpty
                      ? primaryColor
                      : mintGreen.withOpacity(0.2),
                  borderColor: quantityController.text.isNotEmpty
                      ? primaryColor
                      : mintGreen,
                  textStyle: AppTextStyle.bodyLargeBlack500.copyWith(
                      color: quantityController.text.isNotEmpty
                          ? white
                          : mintGreen),
                  icon: Icons.arrow_forward_ios,
                  borderRadius: 6,
                  iconSize: 15,
                  iconColor:
                      quantityController.text.isNotEmpty ? white : mintGreen,
                ),
              ],
            ),
          ),

          Padding(
              padding: AppSpacing.paddingH20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Quantity",
                    style: AppTextStyle.labelMediumGrey14,
                  ),
                  AppSpacing.height10,
                  SizedBox(
                    child: CustomTextField(
                      hintText: "Enter Quantity",
                      controller: quantityController,
                      keyboardType: TextInputType.number,
                      onChanged: (v) {
                        setState(() {
                          VendorSessionController().quantity = v;
                        });
                      },
                    ),
                  )
                ],
              )),

          Padding(
            padding: AppSpacing.paddingV20,
            child: Center(
              child: Text(
                "Note: Enter the number of pieces available in your inventory.",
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
    );
  }
}
