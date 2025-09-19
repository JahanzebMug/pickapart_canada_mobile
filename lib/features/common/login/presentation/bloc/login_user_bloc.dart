// ignore_for_file: unused_field

import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/services/notification_service.dart';
import 'package:picksapart/features/common/login/domain/entities/login_entity.dart';
import 'package:picksapart/features/common/login/domain/use_cases/login_user_usecase.dart';
import 'package:picksapart/features/common/login/domain/use_cases/update_fcm_usecase.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/get_profile_by_id_entity.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/use_cases/get_profile_by_id_usecase.dart';

part 'login_user_event.dart';
part 'login_user_state.dart';

class LoginUserBloc extends Bloc<LoginUserEvent, LoginUserState> {
  final LoginUserUseCase _loginUserUseCase;
  final GetProfileByIdUseCase _byIdUseCase;
  final UpdateFcmUseCase _updateFcmUseCase;
  final NotificationServices _notificationServices;
  bool _isRememberMeChecked = false;
  bool get isRememberMeChecked => _isRememberMeChecked;
  LoginUserBloc({
    required LoginUserUseCase loginUserUseCase,
    required GetProfileByIdUseCase byIdUseCase,
    required UpdateFcmUseCase updateFcmUseCase,
    required NotificationServices notificationServices,
  })  : _loginUserUseCase = loginUserUseCase,
        _byIdUseCase = byIdUseCase,
        _updateFcmUseCase = updateFcmUseCase,
        _notificationServices = notificationServices,
        super(LoginUserInitial()) {
    on<LoginEvent>(_loginUser);
    on<ToggleRememberMeEvent>(_onToggleRememberMe);
    on<GetProfileByIdEvent>(_getProfileById);
  }

  FutureOr<void> _loginUser(
      LoginEvent event, Emitter<LoginUserState> emit) async {
    emit(LoginLoadingState());

    final result = await _loginUserUseCase(
        LoginParams(email: event.email, passward: event.passward));

    result.fold(
      (failure) {
        emit(LoginFailureState(message: _mapFailureToMessage(failure)));
      },
      (loginResponse) async {
        if (loginResponse.status == false) {
          emit(LoginFailureState(message: loginResponse.message));
        } else {
          emit(LoginSuccessState(loginEntity: loginResponse));

          final String? token = await _notificationServices.getDeviceToken();
          debugPrint("NEW TOKEN IS $token");

          final fcmResult = await _updateFcmUseCase(
            UpdateFcmParams(
                accID: loginResponse.account.accId, fcm: token ?? ""),
          );

          fcmResult.fold(
            (f) =>
                debugPrint('❌ Update FCM failed: ${_mapFailureToMessage(f)}'),
            (ok) => debugPrint(
                '✅ Update FCM: status=${ok.status}, message=${ok.message}'),
          );
        }
      },
    );
  }

  FutureOr<void> _onToggleRememberMe(
    ToggleRememberMeEvent event,
    Emitter<LoginUserState> emit,
  ) {
    // Toggle the current value
    _isRememberMeChecked = !_isRememberMeChecked;

    // Emit a state to inform listeners of the updated checkbox state
    emit(RememberMeToggledState(isRememberMeChecked: _isRememberMeChecked));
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

  FutureOr<void> _getProfileById(
      GetProfileByIdEvent event, Emitter<LoginUserState> emit) async {
    emit(GetProfilesByIdLoading());

    final result =
        await _byIdUseCase(GetProfileByIdParams(accountId: event.accountId)

            // VendorProfilesParams(
            //   accountId: event.accountId, vendorId: event.vendorID)

            );

    result.fold(
      (failure) {
        emit(GetProfilesByIdFailure(error: _mapFailureToMessage(failure)));
      },
      (res) async {
        if (res.status == false) {
          emit(GetProfilesByIdFailure(error: res.message));
        } else {
          emit(GetProfilesByIdSuccess(getProfileByIdEntity: res));
        }
      },
    );
    return null;
  }
}
