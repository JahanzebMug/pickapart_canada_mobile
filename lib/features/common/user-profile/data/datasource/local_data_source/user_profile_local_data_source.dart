import 'package:picksapart/core/services/hive/main_box.dart';

abstract interface class UserProfileLocalDataSource {
  Future<void> saveUserData(
      {String? email, String? firstName, String? lastName, String? phone});
}

class UserProfileLocalDataSourceImpl implements UserProfileLocalDataSource {
  final MainBoxMixin mainBoxMixin;

  UserProfileLocalDataSourceImpl({
    required this.mainBoxMixin,
  });
  @override
  Future<void> saveUserData(
      {String? email,
      String? firstName,
      String? lastName,
      String? phone}) async {
    await mainBoxMixin.addData(MainBoxKeys.firsName, firstName);
    await mainBoxMixin.addData(MainBoxKeys.lastName, lastName);
    await mainBoxMixin.addData(MainBoxKeys.email, email);
    await mainBoxMixin.addData(MainBoxKeys.userPhone, phone);
  }
}
