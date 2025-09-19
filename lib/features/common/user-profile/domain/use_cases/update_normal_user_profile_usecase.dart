import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/user-profile/domain/repositories/user_profile_repository.dart';

class UpdateNormalUserProfileUseCase
    implements UseCase<bool, UpdateNormalUserProfileParams> {
  final UserProfileRepository repository;

  UpdateNormalUserProfileUseCase({required this.repository});

  @override
  Future<Either<Failure, bool>> call(UpdateNormalUserProfileParams params) {
    return repository.updateNormalUserProfile(
      accId: params.accId,
      firstName: params.firstName,
      lastName: params.lastName,
      phone: params.phone,
      email: params.email,
    );
  }
}

class UpdateNormalUserProfileParams {
  final String accId;
  final String firstName;
  final String lastName;
  final String phone;
  final String email;

  UpdateNormalUserProfileParams({
    required this.accId,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.email,
  });
}
