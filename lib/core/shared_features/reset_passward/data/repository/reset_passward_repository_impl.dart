// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/shared_features/reset_passward/data/datasource/remote_data_source/reset_passward_remote_data_source.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/entities/generate_otp_entity.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/entities/reset_passward_entity.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/entities/reset_passward_verify_otp_entity.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/repositories/reset_passward_repository.dart';

class ResetPasswardRepositoryImpl implements ResetPasswardRepository {
  ResetPasswardRemoteDataSource resetPasswardRemoteDataSource;
  ResetPasswardRepositoryImpl({
    required this.resetPasswardRemoteDataSource,
  });
  @override
  Future<Either<Failure, ResetPasswardGenerateOtpEntity>> generateOtp(
      {required String accId,
      required String deviceInfo,
      required String email,
      required String subVendorId,
      required String action}) async {
    try {
      final result = await resetPasswardRemoteDataSource.generateOtp(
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
  Future<Either<Failure, ResetPasswardEntity>> resetPassward(
      {required String otpId,
      required String accId,
      required String subVendorId,
      required String passward}) async {
    try {
      final result = await resetPasswardRemoteDataSource.resetPassward(
          otpId: otpId,
          accId: accId,
          subVendorId: subVendorId,
          passward: passward);

      return right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  @override
  Future<Either<Failure, ResetPassVerifyOtpEntity>> verifyOtp(
      {required String otpId,
      required String otp,
      required String operationCode,
      required String deviceInfo}) async {
    try {
      final result = await resetPasswardRemoteDataSource.verifyOtp(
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
