import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/common/login/domain/entities/login_entity.dart';
import 'package:picksapart/features/common/login/domain/entities/update_fcm.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/get_profile_by_id_entity.dart';

abstract interface class LoginRepository {
  Future<Either<Failure, LoginEntity>> loginUser({
    required String email,
    required String passward,
  });

  Future<Either<Failure, GetProfileByIdEntity>> getProfileById({
    required String accountId,
  });

  // ========== UPDATE FCM
  Future<Either<Failure, UpdateFcmEntity>> updateFcm({
    required String accountId,
    required String fcmToken,
  });
}
