import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/network/dio_client.dart';
import 'package:picksapart/core/network/list_api.dart';
import 'package:picksapart/features/common/login/data/datasource/local_data_source/login_local_data_source.dart';
import 'package:picksapart/features/common/login/data/model/login_model.dart';
import 'package:picksapart/features/common/login/data/model/update_fcm_model.dart';
import 'package:picksapart/features/vendor/vendor_account/data/model/get_profile_by_entity_model.dart';

abstract interface class LoginRemoteDataSource {
  Future<LoginModel> loginUser(
      {required String email, required String passward});

  Future<GetProfileByIdModel> getProfileById({
    required String accountId,
  });

  // ========== UPDATE FCM
  Future<UpdateFcmModel> updateFcm({
    required String accountId,
    required String fcmToken,
  });
}

class LoginRemoteDataSourceImpl implements LoginRemoteDataSource {
  final DioClient dioClient;
  final LoginLocalDataSource loginLocalDataSource;

  LoginRemoteDataSourceImpl({
    required this.dioClient,
    required this.loginLocalDataSource,
  });
  @override
  Future<LoginModel> loginUser({
    required String email,
    required String passward,
  }) async {
    Map<String, dynamic> data = {"email": email, "password": passward};
    var url = ListAPI.loginUser;

    final result = await dioClient.postRequest<LoginModel>(url, data: data,
        converter: (response) {
      return LoginModel.fromJson(response);
    });

    return result.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (loginResponse) async {
        if (loginResponse.status == false) {
          throw ServerException(false, loginResponse.message);
        } else {
          if (loginResponse.account.systemState.stateName == "Verified") {
            await loginLocalDataSource.saveUserData(loginResponse);
          }
          return loginResponse;
        }
      },
    );
  }

  @override
  Future<GetProfileByIdModel> getProfileById(
      {required String accountId}) async {
    var url = "${ListAPI.getProfileById}?acc_id=$accountId";

    final result = await dioClient.getRequest(url, converter: (response) {
      return GetProfileByIdModel.fromJson(response);
    });

    return result.fold((l) {
      throw ServerException(false, l.toString());
    }, (respose) {
      if (respose.status == false) {
        throw ServerException(false, respose.message);
      } else {
        return respose;
      }
    });
  }

  @override
  Future<UpdateFcmModel> updateFcm(
      {required String accountId, required String fcmToken}) async {
    var url = ListAPI.updateFcm;

    Map<String, dynamic> data = {"acc_id": accountId, "fcm_token": fcmToken};

    final result = await dioClient.postRequest<UpdateFcmModel>(url, data: data,
        converter: (response) {
      return UpdateFcmModel.fromJson(response);
    });

    return result
        .fold((failure) => throw ServerException(false, failure.toString()),
            (fcmUpdateRes) async {
      if (fcmUpdateRes.status == false) {
        throw ServerException(false, fcmUpdateRes.message);
      }
      return fcmUpdateRes;
    });
  }
}
