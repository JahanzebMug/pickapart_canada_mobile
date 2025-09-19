import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';

class VendorUsePartDescription extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const VendorUsePartDescription(
      {Key? key, required this.onNext, required this.onBack})
      : super(key: key);

  @override
  State<VendorUsePartDescription> createState() =>
      _VendorUsePartDescriptionState();
}

class _VendorUsePartDescriptionState extends State<VendorUsePartDescription> {
  TextEditingController descriptionController = TextEditingController();
  String defaultDescription = "";
  bool useDefaultDescription = true;

  @override
  @override
  void initState() {
    super.initState();
    final session = VendorSessionController();

    String yearsText =
        session.selectedYear.isNotEmpty ? session.selectedYear.join(', ') : '';

    defaultDescription =
        "${session.selectedCategory} $yearsText ${session.make} ${session.model} "
        "${session.selectedPart} ${session.selectedSubPart}";

    descriptionController.text = defaultDescription;
  }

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
                  text: "Next",
                  onPressed: () {
                    if (descriptionController.text.isNotEmpty) {
                      VendorSessionController().defaultDescription =
                          descriptionController.text;
                      widget.onNext();
                    }
                  },
                  backgroundColor: descriptionController.text.isNotEmpty
                      ? primaryColor
                      : mintGreen.withOpacity(0.2),
                  borderColor: descriptionController.text.isNotEmpty
                      ? primaryColor
                      : mintGreen,
                  textStyle: AppTextStyle.bodyLargeBlack500.copyWith(
                      color: descriptionController.text.isNotEmpty
                          ? white
                          : mintGreen),
                  icon: Icons.arrow_forward_ios,
                  borderRadius: 6,
                  iconSize: 15,
                  iconColor:
                      descriptionController.text.isNotEmpty ? white : mintGreen,
                ),
              ],
            ),
          ),
          Padding(
            padding: AppSpacing.paddingH20V20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Product Description (250 Words Max)",
                  style: AppTextStyle.labelMediumGrey14,
                ),
                AppSpacing.height20,
                TextField(
                  controller: descriptionController,
                  style: AppTextStyle.labelMediumGrey14.copyWith(fontSize: 11),
                  minLines: 2,
                  maxLines: 5,
                  decoration: InputDecoration(
                    hintText: "Enter product description...",
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: primaryColor),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide:
                          const BorderSide(color: primaryColor, width: 2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      descriptionController.text = value;
                    });
                  },
                ),
                Padding(
                  padding: AppSpacing.paddingV20,
                  child: Text(
                    "When clicked it will pick product details and set as the description",
                    style: AppTextStyle.labelMediumGrey14.copyWith(
                        color: darkred,
                        fontWeight: FontWeight.normal,
                        fontSize: 12),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Checkbox(
                      activeColor: Colors.blue,
                      value: useDefaultDescription,
                      onChanged: (value) {
                        setState(() {
                          useDefaultDescription = value!;
                          if (useDefaultDescription) {
                            descriptionController.text = defaultDescription;
                          } else {
                            descriptionController.clear();
                          }
                        });
                      },
                    ),
                    Text(
                      "Use Interchange Description",
                      style: AppTextStyle.labelMediumGrey14,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
