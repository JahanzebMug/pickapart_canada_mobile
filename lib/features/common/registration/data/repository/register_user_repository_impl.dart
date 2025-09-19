import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/common/registration/data/datasource/remote_data_source/register_user_remote_data_source.dart';
import 'package:picksapart/features/common/registration/domain/entities/registration_entity.dart';
import 'package:picksapart/features/common/registration/domain/repository/register_user_repository.dart';

class RegisterUserRepositoryImpl implements RegisterUserRepository {
  final RegisterUserRemoteDataSource registerUserRemoteDataSource;

  RegisterUserRepositoryImpl({
    required this.registerUserRemoteDataSource,
  });

  @override
  Future<Either<Failure, RegistrationEntity>> registerUser({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String passward,
    required String deviceInfo,
    required String userType,
    required String fcmToken,
  }) async {
    try {
      final result = await registerUserRemoteDataSource.registerUser(
          firstName: firstName,
          lastName: lastName,
          email: email,
          phone: phone,
          passward: passward,
          deviceInfo: deviceInfo,
          userType: userType,
          fcmToken: fcmToken);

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
