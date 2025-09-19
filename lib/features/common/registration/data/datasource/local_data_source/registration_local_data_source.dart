import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';

abstract interface class RegistrationLocalDataSource {
  Future<void> saveUserData(
      {required String firstName,
      required String lastName,
      required String email,
      required String phone,
      required bool isUserRegistered});
}

class RegistrationLocalDataSourceImpl implements RegistrationLocalDataSource {
  final MainBoxMixin mainBoxMixin;

  RegistrationLocalDataSourceImpl({
    required this.mainBoxMixin,
  });
  @override
  Future<void> saveUserData(
      {required String firstName,
      required String lastName,
      required String email,
      required String phone,
      required bool isUserRegistered}) async {
    await mainBoxMixin.addData(MainBoxKeys.firsName, firstName);
    await mainBoxMixin.addData(MainBoxKeys.lastName, lastName);
    await mainBoxMixin.addData(MainBoxKeys.email, email);
    await mainBoxMixin.addData(MainBoxKeys.userPhone, phone);
    await mainBoxMixin.addData(MainBoxKeys.isUserRegistered, isUserRegistered);

    SessionController().setNormalUserData(
        firstName: MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? "",
        lastName: MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? "",
        email: MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "",
        phone: MainBoxMixin.mainBox?.get(MainBoxKeys.userPhone.name) ?? "",
        profileImage: MainBoxMixin.mainBox
                ?.get(MainBoxKeys.normalUserProfileImage.name) ??
            "");
  }
}
