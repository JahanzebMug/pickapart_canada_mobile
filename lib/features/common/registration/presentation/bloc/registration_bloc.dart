// ignore_for_file: non_constant_identifier_names

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/helper/device_helper/device_info_service.dart';
import 'package:picksapart/features/common/registration/domain/entities/registration_entity.dart';
import 'package:picksapart/features/common/registration/domain/use_cases/register_user_usecase.dart';

part 'registration_event.dart';
part 'registration_state.dart';

class RegistrationBloc extends Bloc<RegistrationEvent, RegistrationState> {
  final RegisterUserUsecase _RegisterUserUsecase;
  final DeviceInfoService _deviceInfoService;

  RegistrationBloc({
    required RegisterUserUsecase RegisterUserUsecase,
    required DeviceInfoService deviceInfoService,
  })  : _RegisterUserUsecase = RegisterUserUsecase,
        _deviceInfoService = deviceInfoService,
        super(IndexInitialState()) {
    on<UserRegistrationEvent>(_registereUser);
  }

  // Future<void> _registereUser(
  //     UserRegistrationEvent event, Emitter<RegistrationState> emit) async {
  //   emit(RegistrationLoadingState());
  //   final deviceInfo = await _deviceInfoService.getFormattedDeviceInfo();
  //   final fcmToken = (event.fcmToken.isEmpty)
  //       ? "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
  //       : event.fcmToken;

  //   final result = await _RegisterUserUsecase(UserSignUpParams(
  //       firstName: event.firstName,
  //       lastName: event.lastName,
  //       phone: event.phone,
  //       email: event.email,
  //       password: event.password,
  //       deviceInfo: deviceInfo,
  //       userType: event.accountType,
  //       fcmToken: fcmToken));

  //   result.fold(
  //     (failure) {
  //       emit(RegistrationFailuirState(message: _mapFailureToMessage(failure)));
  //     },
  //     (registerUserResponse) {
  //       if (registerUserResponse.status == false) {
  //         emit(RegistrationFailuirState(
  //           message: registerUserResponse.message,
  //         ));
  //       } else {
  //         emit(RegistrationSuccessState(
  //           registrationEntity: registerUserResponse,
  //         ));
  //       }
  //     },
  //   );
  // }

  Future<void> _registereUser(
    UserRegistrationEvent event,
    Emitter<RegistrationState> emit,
  ) async {
    emit(RegistrationLoadingState());

    try {
      // Robust device info (never let this throw)
      String deviceInfo;
      try {
        deviceInfo = await _deviceInfoService.getFormattedDeviceInfo();
      } catch (e) {
        deviceInfo = 'unknown-device'; // fallback so we still proceed
      }

      final fcmToken = (event.fcmToken.isEmpty)
          ? "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
          : event.fcmToken;

      final result = await _RegisterUserUsecase(
        UserSignUpParams(
          firstName: event.firstName,
          lastName: event.lastName,
          phone: event.phone,
          email: event.email,
          password: event.password,
          deviceInfo: deviceInfo,
          userType: event.accountType,
          fcmToken: fcmToken,
        ),
      );

      result.fold(
        (failure) {
          // Left: repo/usecase handled error path
          emit(
              RegistrationFailuirState(message: _mapFailureToMessage(failure)));
        },
        (registerUserResponse) {
          // Right: API responded; still treat status==false as failure
          if (registerUserResponse.status == false) {
            emit(RegistrationFailuirState(
              message: registerUserResponse.message,
            ));
          } else {
            emit(RegistrationSuccessState(
              registrationEntity: registerUserResponse,
            ));
          }
        },
      );
    } catch (e) {
      // Anything thrown before/inside the call now ends the loading state
      emit(RegistrationFailuirState(
        message: 'Something went wrong. Please try again.',
      ));
    }
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is MachineFailure) {
      return failure.message;
    } else {
      return 'Unexpected error occurred';
    }
  }
}
