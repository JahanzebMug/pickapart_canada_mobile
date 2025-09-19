// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/common/login/data/datasource/remote_data_source/login_user_remote_datasource.dart';
import 'package:picksapart/features/common/login/domain/entities/login_entity.dart';
import 'package:picksapart/features/common/login/domain/entities/update_fcm.dart';
import 'package:picksapart/features/common/login/domain/repositories/login_repository.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/get_profile_by_id_entity.dart';

class LoginRepositoryIml implements LoginRepository {
  LoginRemoteDataSource loginRemoteDataSource;
  LoginRepositoryIml({
    required this.loginRemoteDataSource,
  });
  @override
  Future<Either<Failure, LoginEntity>> loginUser({
    required String email,
    required String passward,
  }) async {
    try {
      final result = await loginRemoteDataSource.loginUser(
        email: email,
        passward: passward,
      );

      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  @override
  Future<Either<Failure, GetProfileByIdEntity>> getProfileById(
      {required String accountId}) async {
    try {
      final result =
          await loginRemoteDataSource.getProfileById(accountId: accountId);

      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  @override
  Future<Either<Failure, UpdateFcmEntity>> updateFcm(
      {required String accountId, required String fcmToken}) async {
    try {
      final result = await loginRemoteDataSource.updateFcm(
          accountId: accountId, fcmToken: fcmToken);

      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }
}
