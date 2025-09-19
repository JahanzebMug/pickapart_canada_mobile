import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/network/dio_client.dart';
import 'package:picksapart/core/network/list_api.dart';
import 'package:picksapart/features/common/verification_code/data/model/generate_verification_code_model.dart';
import 'package:picksapart/features/common/verification_code/data/model/verify_otp_model.dart';

abstract interface class VerificationCodeRemoteDataSource {
  Future<GenerateVerificationCodeModel> generateOtp(
      {required accId,
      required String deviceInfo,
      required email,
      required String subVendorId,
      required String action});

  Future<VerifyOtpModel> verifyOtp(
      {required String otpId,
      required String otp,
      required String operationCode,
      required String deviceInfo});
}

class VerificationCodeRemoteDataSourceImpl
    implements VerificationCodeRemoteDataSource {
  final DioClient dioClient;

  VerificationCodeRemoteDataSourceImpl({required this.dioClient});

  ///   GENERATE OTP
  @override
  Future<GenerateVerificationCodeModel> generateOtp(
      {required accId,
      required String deviceInfo,
      required email,
      required String subVendorId,
      required String action}) async {
    Map<String, dynamic> data = {
      "acc_id": accId,
      "email": email,
      "sub_vendor_id": subVendorId,
      "action": action,
      "device_info": deviceInfo
    };
    var url = ListAPI.generateOtp;

    var res = await dioClient.postRequest<GenerateVerificationCodeModel>(
      url,
      data: data,
      converter: (response) => GenerateVerificationCodeModel.fromJson(response),
    );

    return res.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (response) => response,
    );
  }

  ///   VERIFY OTP
  @override
  Future<VerifyOtpModel> verifyOtp(
      {required String otpId,
      required String otp,
      required String operationCode,
      required String deviceInfo}) async {
    Map<String, dynamic> data = {
      "otp_id": otpId,
      "otp": otp,
      "device_info": deviceInfo,
      "operation_code": operationCode
    };
    var url = ListAPI.verifyOtp;

    var res = await dioClient.postRequest<VerifyOtpModel>(
      url,
      data: data,
      converter: (response) => VerifyOtpModel.fromJson(response),
    );

    return res.fold(
      (failure) => throw ServerException(false, failure.toString()),
      (response) => response,
    );
  }
}
