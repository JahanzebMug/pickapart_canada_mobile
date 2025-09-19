// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/registration/domain/entities/registration_entity.dart';
import 'package:picksapart/features/common/registration/domain/repository/register_user_repository.dart';

class RegisterUserUsecase
    implements UseCase<RegistrationEntity, UserSignUpParams> {
  RegisterUserRepository registerUserRepository;
  RegisterUserUsecase({
    required this.registerUserRepository,
  });

  @override
  Future<Either<Failure, RegistrationEntity>> call(UserSignUpParams params) {
    return registerUserRepository.registerUser(
        firstName: params.firstName,
        lastName: params.lastName,
        email: params.email,
        phone: params.phone,
        passward: params.password,
        deviceInfo: params.deviceInfo,
        userType: params.userType,
        fcmToken: params.fcmToken);
  }
}

class UserSignUpParams {
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String password;
  final String deviceInfo;
  final String userType;

  final String fcmToken;

  UserSignUpParams(
      {required this.firstName,
      required this.lastName,
      required this.phone,
      required this.email,
      required this.password,
      required this.deviceInfo,
      required this.userType,
      required this.fcmToken});
}
