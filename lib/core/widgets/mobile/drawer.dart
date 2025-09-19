import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';

class SideDrawer extends StatelessWidget {
  const SideDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    String? firstName = MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name);
    String? lastName = MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name);
    String? email = MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";
    return Drawer(
      backgroundColor: white,
      child: Padding(
        padding: AppSpacing.paddingH20V8,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: Image.asset(
                    AppImages.cancel,
                    height: 20,
                    width: 20,
                  )),
            ),
            Row(
              children: [
                Image.asset(
                  AppImages.uploadUserImage,
                  height: 50,
                  width: 50,
                ),
                AppSpacing.width20,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 160,
                      child: Text(
                        "$firstName $lastName",
                        style: AppTextStyle.labelSmall
                            .copyWith(color: blackTextColor),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(
                      width: 160,
                      child: Text(
                        email ?? "client@quickfixgarage.com",
                        style: AppTextStyle.labelSmall.copyWith(
                            color: blackTextColor,
                            fontWeight: FontWeight.w100,
                            fontSize: 11),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    )
                  ],
                ),
              ],
            ),
            AppSpacing.height20,
            const Divider(
              color: appTheme,
            ),
            AppSpacing.height20,
            ListTile(
              onTap: () {
                context.goNamed(
                  Routes.userProfile.name,
                );
              },
              tileColor: customCreamColor,
              contentPadding: AppSpacing.paddingH20,
              leading: SvgPicture.asset(
                AppImages.register,
                height: 35,
              ),
              title: Text(
                AppLabelMobile.myProfile,
                style: AppTextStyle.displaySmall,
              ),
              subtitle: Text(
                "${AppLabelMobile.awaitedVerification} ",
                style: AppTextStyle.bodyMedium.copyWith(color: dangerColor),
              ),
            ),
            Divider(
              color: appTheme.withOpacity(0.2),
            ),
            ListTile(
              onTap: () {},
              contentPadding: AppSpacing.paddingH12,
              leading: Image.asset(
                AppImages.settings,
                height: 40,
              ),
              title: Text(
                AppLabelMobile.setting,
                style: AppTextStyle.displaySmall,
              ),
            ),
            Divider(
              color: appTheme.withOpacity(0.2),
            ),
            ListTile(
              onTap: () {},
              contentPadding: AppSpacing.paddingH12,
              leading: Image.asset(
                AppImages.notifications,
                height: 40,
              ),
              title: Text(
                AppLabelMobile.notifications,
                style: AppTextStyle.displaySmall,
              ),
            ),
            Divider(
              color: appTheme.withOpacity(0.2),
            ),
            ListTile(
              onTap: () async {
                context.goNamed(
                  Routes.login.name,
                  extra: {'clearStack': true},
                );
                await MainBoxMixin().logoutBox();
              },
              contentPadding: AppSpacing.paddingH12,
              leading: Image.asset(
                AppImages.logout,
                height: 40,
              ),
              title: Text(
                AppLabelMobile.logOut,
                style: AppTextStyle.displaySmall,
              ),
            ),
            AppSpacing.height10,
            Text(
              "More Accounts",
              style: AppTextStyle.displaySmall,
            ),
            Divider(
              color: appTheme.withOpacity(0.2),
            ),
            CustomButton(
                height: 50,
                width: double.infinity,
                text: "+ Create a Business Account",
                borderColor: primaryColor,
                backgroundColor: primaryColor,
                borderRadius: 12,
                textStyle:
                    AppTextStyle.labelMediumWhit17.copyWith(fontSize: 12),
                onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
