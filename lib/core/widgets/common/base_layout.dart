// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/widgets/mobile/app_bar.dart';
import 'package:picksapart/core/widgets/mobile/drawer.dart';

class BaseLayout extends StatelessWidget {
  final Widget child;
  final bool isSingleChildScrollView;
  bool hasAppBar;
  Function? onBackPress;
  bool isHomePAge;
  int firstFlex;
  int secondFlex;
  bool hasBottomNavBar;
  Color topColor;
  Color bottomColor;
  bool isVendor;

  BaseLayout(
      {Key? key,
      required this.child,
      this.isSingleChildScrollView = false,
      this.hasAppBar = false,
      this.onBackPress,
      this.firstFlex = 2,
      this.secondFlex = 1,
      this.hasBottomNavBar = false,
      this.isHomePAge = false,
      this.isVendor = false,
      this.topColor = mintGreen,
      this.bottomColor = mintGreen})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Widget content =
        isSingleChildScrollView ? SingleChildScrollView(child: child) : child;

    return SafeArea(
      child: Scaffold(
        backgroundColor: mintGreen,
        appBar: hasAppBar
            ? CustomAppBar(
                onBackPressed: () {
                  onBackPress!();
                },
                isHomePage: isHomePAge,
                isVendor: isVendor,
              )
            : null,
        drawer: const SideDrawer(),
        resizeToAvoidBottomInset: true,
        // bottomNavigationBar: hasBottomNavBar ? const BottomNavBar() : null,
        body: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  flex: firstFlex,
                  child: Container(color: topColor),
                ),
                Expanded(
                  flex: secondFlex,
                  child: Container(color: bottomColor),
                ),
              ],
            ),
            content
          ],
        ),
      ),
    );
  }
}
