import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/network/dio_client.dart';
import 'package:picksapart/core/network/list_api.dart';
import 'package:picksapart/core/shared_features/reset_passward/data/model/reset_passward_generate_otp_model.dart';
import 'package:picksapart/core/shared_features/reset_passward/data/model/reset_passward_model.dart';
import 'package:picksapart/core/shared_features/reset_passward/data/model/reset_passward_verify_otp_model.dart';

abstract interface class ResetPasswardRemoteDataSource {
  Future<ResetPassGenerateOtpModel> generateOtp(
      {required accId,
      required deviceInfo,
      required email,
      required subVendorId,
      required action});

  Future<ResetPasswardVerifyOtpModel> verifyOtp(
      {required otpId,
      required otp,
      required operationCode,
      required deviceInfo});

  Future<ResetPasswardModel> resetPassward({
    required otpId,
    required accId,
    required subVendorId,
    required passward,
  });
}

class ResetPasswardRemoteDataSourceImpl
    implements ResetPasswardRemoteDataSource {
  final DioClient dioClient;

  ResetPasswardRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<ResetPassGenerateOtpModel> generateOtp(
      {required accId,
      required deviceInfo,
      required email,
      required subVendorId,
      required action}) async {
    Map<String, dynamic> data = {
      "acc_id": accId,
      "email": email,
      "sub_vendor_id": " ",
      "action": action,
      // "device_info": deviceInfo
    };
    var url = ListAPI.generateOtp;

    var res = await dioClient.postRequest<ResetPassGenerateOtpModel>(
      url,
      data: data,
      converter: (response) => ResetPassGenerateOtpModel.fromJson(response),
    );

    return res.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (response) => response,
    );
  }

  @override
  Future<ResetPasswardModel> resetPassward(
      {required otpId,
      required accId,
      required subVendorId,
      required passward}) async {
    Map<String, dynamic> data = {
      "otp_id": otpId,
      "acc_id": accId,
      "sub_vendor_id": subVendorId,
      "password": passward
    };
    var url = ListAPI.resetPassward;

    var res = await dioClient.postRequest<ResetPasswardModel>(
      url,
      data: data,
      converter: (response) => ResetPasswardModel.fromJson(response),
    );

    return res.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (response) => response,
    );
  }

  @override
  Future<ResetPasswardVerifyOtpModel> verifyOtp(
      {required otpId,
      required otp,
      required operationCode,
      required deviceInfo}) async {
    Map<String, dynamic> data = {
      "otp_id": otpId,
      "otp": otp,
      "device_info": deviceInfo,
      "operation_code": operationCode
    };
    var url = ListAPI.verifyOtp;

    var res = await dioClient.postRequest<ResetPasswardVerifyOtpModel>(
      url,
      data: data,
      converter: (response) => ResetPasswardVerifyOtpModel.fromJson(response),
    );

    return res.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (response) => response,
    );
  }
}
