// ignore_for_file: unused_field

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/helper/device_helper/device_info_service.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/features/common/verification_code/domain/entities/generate_verification_code_entity.dart';
import 'package:picksapart/features/common/verification_code/domain/entities/verify_otp_entity.dart';
import 'package:picksapart/features/common/verification_code/domain/use_cases/generate_verification_code_use_case.dart';
import 'package:picksapart/features/common/verification_code/domain/use_cases/verify_otp_use_case.dart';

part 'verification_code_event.dart';
part 'verification_code_state.dart';

class VerificationCodeBloc
    extends Bloc<VerificationCodeEvent, VerificationCodeState> {
  final GenerateVerificationCodeUseCase _generateVerificationCodeUseCase;
  final VerifyOtpUseCase _otpUseCase;
  final DeviceInfoService _deviceInfoService;

  VerificationCodeBloc({
    required GenerateVerificationCodeUseCase generateVerificationCodeUseCase,
    required VerifyOtpUseCase verifyOtpUseCase,
    required DeviceInfoService deviceInfoService,
  })  : _generateVerificationCodeUseCase = generateVerificationCodeUseCase,
        _otpUseCase = verifyOtpUseCase,
        _deviceInfoService = deviceInfoService,
        super(VerificationCodeInitial()) {
    on<GenerateVerificationCodeEvent>(_onGenerateVerificationCodeEvent);
    on<VerifyOtpEvent>(_verifyOtpCode);
  }

  ///   GENERATE OTP FUNCTION
  Future<void> _onGenerateVerificationCodeEvent(
      GenerateVerificationCodeEvent event,
      Emitter<VerificationCodeState> emit) async {
    final deviceInfo = await _deviceInfoService.getFormattedDeviceInfo();

    final res = await _generateVerificationCodeUseCase(
      GenerateVerificationCodeParams(
          accId: event.accId,
          deviceInfo: deviceInfo,
          email: event.email,
          action: event.action,
          subVendorId: event.subVendorId),
    );

    res.fold(
      (failure) {
        emit(GenerateVerificationCodeFailureState(
            message: _mapFailureToMessage(failure)));
      },
      (generateCodeResponse) {
        if (generateCodeResponse.status == false) {
          emit(GenerateVerificationCodeFailureState(
              message: generateCodeResponse.message));
        } else {
          emit(GenerateVerificationCodeSuccessState(
              generateVerificationCodeEntity: generateCodeResponse));
          SessionController().otpId = generateCodeResponse.otpId;
        }
      },
    );
  }

  Future<void> _verifyOtpCode(
      VerifyOtpEvent event, Emitter<VerificationCodeState> emit) async {
    emit(VerifyOtpLoadingState());
    final deviceInfo = await _deviceInfoService.getFormattedDeviceInfo();

    final result = await _otpUseCase(VerifyOtpParams(
        otpId: event.otpId,
        otp: event.otp,
        deviceInfo: deviceInfo,
        operationCode: event.operationCode));

    result.fold((failure) {
      emit(VerifyOtpFailureState(error: _mapFailureToMessage(failure)));
    }, (response) {
      if (response.status == false) {
        VerifyOtpFailureState(error: response.message);
      } else {
        emit(VerifyOtpSuccessState(verifyOtpEntity: response));
      }
    });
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
