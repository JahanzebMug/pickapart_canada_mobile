// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/helper/validators.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/widgets/common/custom_text_field.dart';
import 'package:picksapart/core/widgets/common/reuseable_dropdown.dart';

class ProfileUserSelectionPage extends StatefulWidget {
  const ProfileUserSelectionPage({super.key});

  @override
  State<ProfileUserSelectionPage> createState() =>
      _ProfileUserSelectionPageState();
}

class _ProfileUserSelectionPageState extends State<ProfileUserSelectionPage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController bussineesNameController = TextEditingController();

  String selectedValue = "Select Bussiness Type";
  String accountType = MainBoxMixin.mainBox?.get(MainBoxKeys.type.name) ?? "";
  @override
  void initState() {
    super.initState();

    /// Set default dropdown value based on account type
    if (accountType == AccountTypes.garage) {
      selectedValue = BussinessTypes.serviceShop;
    } else if (accountType == AccountTypes.vendor) {
      selectedValue = BussinessTypes.suppliersBussiness;
    } else {
      selectedValue = "Select Bussiness Type";
    }

    /// Set in SessionController immediately
    if (selectedValue != "Select Bussiness Type") {
      SessionController().selectedBussinessType = selectedValue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BaseLayout(
          isSingleChildScrollView: true,
          firstFlex: 2,
          secondFlex: 3,
          topColor: mintGreen,
          bottomColor: white,
          child: Container(
            margin: AppSpacing.paddingH20V100,
            width: double.infinity,
            decoration: customContainerDecoration(
                borderColor: primaryColor, borderRadius: 12),
            child: Padding(
              padding: AppSpacing.paddingH20V8,
              child: Form(
                key: formKey,
                child: Column(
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
                        Text(
                          "Back",
                          style: AppTextStyle.labelSmall
                              .copyWith(color: blackTextColor),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    AppSpacing.height20,
                    Center(
                      child: Text("Create Business Account",
                          style: AppTextStyle.titleMedium),
                    ),
                    AppSpacing.height20,
                    Row(
                      children: [
                        Text(
                          "Business Account Details",
                          style: AppTextStyle.displaySmall,
                        ),
                        Text(
                          "*",
                          style: AppTextStyle.displaySmall
                              .copyWith(color: deepRed),
                        )
                      ],
                    ),
                    Divider(
                      color: appTheme.withOpacity(0.2),
                    ),
                    AppSpacing.height10,
                    Text(
                      "Business Name",
                      style: AppTextStyle.labelMediumGrey14,
                    ),
                    AppSpacing.height10,
                    CustomTextField(
                      hintText: "Enter Bussiness Name",
                      controller: bussineesNameController,
                      validator: ValidationHelpers().emptyStringValidator,
                      onChanged: (v) {
                        SessionController().bussinessName = v;

                        debugPrint(
                            "SESSION CONTROLLER BUSSINESS NAME IS ${SessionController().bussinessName}");
                      },
                    ),
                    AppSpacing.height10,
                    CustomDropdown<String>(
                      items: const [
                        'Select Bussiness Type',
                        'Service Shop / Garage',
                        'Supplier / Bussiness',
                      ],
                      selectedValue: selectedValue == 'Select Bussiness Type'
                          ? 'Select Bussiness Type'
                          : selectedValue,
                      borderColor: primaryColor.withOpacity(0.3),
                      label: "Register As",
                      hasLabel: true,
                      labelStyle: AppTextStyle.labelMediumGrey14,
                      onChanged: (String? value) {
                        if (value == null) return;

                        /// Restriction logic
                        if (accountType == AccountTypes.garage &&
                            value == BussinessTypes.suppliersBussiness) {
                          showMessageDialog(
                            context,
                            "Garage accounts cannot select 'Supplier / Bussiness'",
                            isWarning: true,
                          );
                          return;
                        }

                        if (accountType == AccountTypes.vendor &&
                            value == BussinessTypes.serviceShop) {
                          showMessageDialog(
                            context,
                            "Vendor accounts cannot select 'Service Shop / Garage'",
                            isWarning: true,
                          );
                          return;
                        }

                        setState(() {
                          selectedValue = value;
                          SessionController().selectedBussinessType =
                              selectedValue;
                          debugPrint(
                              "SESSION CONTROLLER BUSSINESS TYPE IS ${SessionController().selectedBussinessType}");
                        });
                      },
                    ),
                    AppSpacing.height10,
                    CustomButton(
                        height: 50,
                        width: double.infinity,
                        text: "+ Create a Business Account",
                        borderColor: primaryColor,
                        backgroundColor: primaryColor,
                        borderRadius: 12,
                        textStyle: AppTextStyle.labelMediumWhit17.copyWith(
                          fontSize: 12,
                        ),
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            selectedValue == "Select Bussiness Type"
                                ? showMessageDialog(
                                    context, "Please Select Bussiness Type",
                                    isWarning: true)
                                : context.pushNamed(
                                    Routes.userProfile.name,
                                  );
                          }
                        }),
                    AppSpacing.height10,
                    CustomButton(
                        height: 50,
                        width: double.infinity,
                        text: "Cancel",
                        borderColor: primaryColor,
                        backgroundColor: transparent,
                        borderRadius: 12,
                        textStyle: AppTextStyle.labelMediumWhit17
                            .copyWith(fontSize: 12, color: primaryColor),
                        onPressed: () {
                          Navigator.of(context).pop();
                        }),
                    AppSpacing.height20,
                  ],
                ),
              ),
            ),
          )),
    );
  }
}
