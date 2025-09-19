// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:fpdart/fpdart.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/login/domain/entities/login_entity.dart';
import 'package:picksapart/features/common/login/domain/repositories/login_repository.dart';

class LoginUserUseCase implements UseCase<LoginEntity, LoginParams> {
  LoginRepository loginRepository;
  LoginUserUseCase({
    required this.loginRepository,
  });
  @override
  Future<Either<Failure, LoginEntity>> call(params) {
    return loginRepository.loginUser(
      email: params.email,
      passward: params.passward,
    );
  }
}

class LoginParams {
  String email;
  String passward;
  // String accId;
  LoginParams({
    required this.email,
    required this.passward,
  });
}
