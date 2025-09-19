import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/network/dio_client.dart';
import 'package:picksapart/core/network/list_api.dart';
import 'package:picksapart/features/common/registration/data/datasource/local_data_source/registration_local_data_source.dart';
import 'package:picksapart/features/common/registration/data/model/user_registration_model.dart';

abstract interface class RegisterUserRemoteDataSource {
  Future<RegistrationModel> registerUser(
      {required String firstName,
      required String lastName,
      required String email,
      required String phone,
      required String passward,
      required String deviceInfo,
      required String userType,
      required String fcmToken});
}

class RegisterUserRemoteDataSourceImple
    implements RegisterUserRemoteDataSource {
  final DioClient dioClient;
  final RegistrationLocalDataSource registrationLocalDataSource;

  RegisterUserRemoteDataSourceImple(
      {required this.dioClient, required this.registrationLocalDataSource});
  @override
  Future<RegistrationModel> registerUser(
      {required String firstName,
      required String lastName,
      required String email,
      required String phone,
      required String passward,
      required String deviceInfo,
      required String userType,
      required String fcmToken}) async {
    var url = ListAPI.registerUser;
    Map<String, dynamic> data = {
      "firstName": firstName,
      "email": email,
      "phone": phone,
      "password": passward,
      "lastName": lastName,
      "account_type": "STR",
      "device_info": deviceInfo,
      "fcm_token": fcmToken
    };

    final result = await dioClient
        .postRequest<RegistrationModel>(url, data: data, converter: (response) {
      return RegistrationModel.fromJson(response);
    });

    return result.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (userModel) async {
        await registrationLocalDataSource.saveUserData(
            firstName: firstName,
            lastName: lastName,
            email: email,
            phone: phone,
            isUserRegistered: true);
        return userModel;
      },
    );
  }
}
