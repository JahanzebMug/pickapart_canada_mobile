import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/features/common/login/data/model/login_model.dart';

abstract interface class LoginLocalDataSource {
  Future<void> saveUserData(LoginModel loginResponse);
}

class LoginLocalDataSourceImpl implements LoginLocalDataSource {
  final MainBoxMixin mainBoxMixin;

  LoginLocalDataSourceImpl({
    required this.mainBoxMixin,
  });
  @override
  Future<void> saveUserData(LoginModel loginResponse) async {
    await mainBoxMixin.addData(
        MainBoxKeys.type, loginResponse.account.accountType);
    await mainBoxMixin.addData(MainBoxKeys.token, loginResponse.token);
    await mainBoxMixin.addData(MainBoxKeys.email, loginResponse.account.email);
    await mainBoxMixin.addData(
        MainBoxKeys.userPhone, loginResponse.account.phone);
    await mainBoxMixin.addData(MainBoxKeys.accId, loginResponse.account.accId);
    await mainBoxMixin.addData(MainBoxKeys.isLogin, true);
    await mainBoxMixin.addData(
        MainBoxKeys.firsName, "${loginResponse.account.firstName} ");

    await mainBoxMixin.addData(
        MainBoxKeys.lastName, "${loginResponse.account.lastName} ");

    await mainBoxMixin.addData(MainBoxKeys.isVerified,
        "${loginResponse.account.systemState.stateName} ");

    await mainBoxMixin.addData(
        MainBoxKeys.vendorId, "${loginResponse.account.vendorID} ");

    try {
      String rawProfile = loginResponse.account.profileUrl;

      // Step 1: Unescape slashes and quotes
      rawProfile = rawProfile.replaceAll(r'\\/', '/'); // \/ => /
      rawProfile = rawProfile.replaceAll(r'\"', '"'); // \" => "

      // Step 2: Remove leading/trailing double quotes
      if (rawProfile.startsWith('"') && rawProfile.endsWith('"')) {
        rawProfile = rawProfile.substring(1, rawProfile.length - 1);
      }

      // Step 3: Decode JSON string to map
      final decoded = jsonDecode(rawProfile);
      String? cleanUrl = decoded['url'];

      if (cleanUrl != null && cleanUrl.isNotEmpty) {
        // Step 4: Remove duplicate slashes (not after https:)
        cleanUrl = cleanUrl.replaceAllMapped(
          RegExp(r'(?<!https:)/{2,}'),
          (match) => '/',
        );

        await mainBoxMixin.addData(
            MainBoxKeys.normalUserProfileImage, cleanUrl);
        SessionController().normalUserProfileImageNotifier.value = cleanUrl;

        SessionController().setNormalUserData(
            firstName:
                MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? "",
            lastName:
                MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? "",
            email: MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "",
            phone: MainBoxMixin.mainBox?.get(MainBoxKeys.userPhone.name) ?? "",
            profileImage: MainBoxMixin.mainBox
                    ?.get(MainBoxKeys.normalUserProfileImage.name) ??
                "");
      }
    } catch (e) {
      debugPrint("❌ Failed to parse profile URL: $e");
    }
  }
}
