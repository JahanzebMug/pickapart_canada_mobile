import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/common/registration/domain/entities/registration_entity.dart';

abstract interface class RegisterUserRepository {
  Future<Either<Failure, RegistrationEntity>> registerUser(
      {required String firstName,
      required String lastName,
      required String email,
      required String phone,
      required String passward,
      required String deviceInfo,
      required String userType,
      required String fcmToken});
}
