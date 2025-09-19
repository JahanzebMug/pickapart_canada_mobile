// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/common/verification_code/data/datasource/remote_data_source/verification_code_remote_datasource.dart';
import 'package:picksapart/features/common/verification_code/domain/entities/generate_verification_code_entity.dart';
import 'package:picksapart/features/common/verification_code/domain/entities/verify_otp_entity.dart';
import 'package:picksapart/features/common/verification_code/domain/repositories/verification_code_repository.dart';

class VerificationCodeRepositoryImpl implements VerificationCodeRepository {
  VerificationCodeRemoteDataSource verificationCodeRemoteDataSource;
  VerificationCodeRepositoryImpl({
    required this.verificationCodeRemoteDataSource,
  });

  @override
  Future<Either<Failure, GenerateVerificationCodeEntity>> generateOtp(
      {required accId,
      required String deviceInfo,
      required email,
      required String subVendorId,
      required String action}) async {
    try {
      final result = await verificationCodeRemoteDataSource.generateOtp(
          accId: accId,
          deviceInfo: deviceInfo,
          email: email,
          subVendorId: subVendorId,
          action: action);

      return right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  @override
  Future<Either<Failure, VerifyOtpEntity>> verifyOtp(
      {required String otpId,
      required String otp,
      required String operationCode,
      required String deviceInfo}) async {
    try {
      final result = await verificationCodeRemoteDataSource.verifyOtp(
          otpId: otpId,
          otp: otp,
          operationCode: operationCode,
          deviceInfo: deviceInfo);
      return right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }
}
