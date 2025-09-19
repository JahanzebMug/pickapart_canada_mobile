import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/helper/device_helper/device_info_service.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/entities/generate_otp_entity.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/entities/reset_passward_entity.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/entities/reset_passward_verify_otp_entity.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/use_cases/reset_pass_generate_otp_code_use_case.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/use_cases/reset_passward_usecase.dart';
import 'package:picksapart/core/shared_features/reset_passward/domain/use_cases/reset_passward_verify_otp_usecase.dart';

part 'reset_pass_event.dart';
part 'reset_pass_state.dart';

class ResetPassBloc extends Bloc<ResetPassEvent, ResetPassState> {
  final ResetPasswardGenerateOtpUseCase _resetPasswardGenerateOtpUseCase;
  final ResetPasswardUseCase _resetPasswardUseCase;
  final ResetPassVerifyOtpUseCase _resetPassVerifyOtpUseCase;
  final DeviceInfoService _deviceInfoService;

  ResetPassBloc({
    required ResetPasswardGenerateOtpUseCase resetPasswardGenerateOtpUseCase,
    required ResetPasswardUseCase resetPasswardUseCase,
    required ResetPassVerifyOtpUseCase resetPassVerifyOtpUseCase,
    required DeviceInfoService deviceInfoService,
  })  : _resetPasswardGenerateOtpUseCase = resetPasswardGenerateOtpUseCase,
        _resetPassVerifyOtpUseCase = resetPassVerifyOtpUseCase,
        _resetPasswardUseCase = resetPasswardUseCase,
        _deviceInfoService = deviceInfoService,
        super(ResetPassInitial()) {
    on<GenerateOtpCodeEvent>(_onGenerateVerificationCodeEvent);
    on<VerifyOtpCodeEvent>(_verifyOtpCode);

    on<ResetPasswardEvent>(_resetPasswardCode);
  }

  Future<void> _onGenerateVerificationCodeEvent(
      GenerateOtpCodeEvent event, Emitter<ResetPassState> emit) async {
    final deviceInfo = await _deviceInfoService.getFormattedDeviceInfo();

    final res = await _resetPasswardGenerateOtpUseCase(
      ResetPasswardGenerateOtpParams(
          accId: event.accId,
          deviceInfo: deviceInfo,
          email: event.email,
          action: event.action,
          subVendorId: event.subVendorId),
    );

    res.fold(
      (failure) {
        emit(GenerateOtpErrorState(error: _mapFailureToMessage(failure)));
      },
      (generateCodeResponse) {
        if (generateCodeResponse.status == false) {
          emit(GenerateOtpErrorState(error: generateCodeResponse.message));
        } else {
          emit(GenerateSuccessState(
              resetPasswardGenerateOtpEntity: generateCodeResponse));
        }
      },
    );
  }

  Future<void> _verifyOtpCode(
      VerifyOtpCodeEvent event, Emitter<ResetPassState> emit) async {
    emit(VerifyotpLoadingState());
    final deviceInfo = await _deviceInfoService.getFormattedDeviceInfo();

    final result = await _resetPassVerifyOtpUseCase(ResetPassVerifyOtpParams(
        otpId: event.otpId,
        otp: event.otp,
        deviceInfo: deviceInfo,
        operationCode: event.operationCode));

    result.fold((failure) {
      emit(VerifyotpErrorState(error: _mapFailureToMessage(failure)));
    }, (response) {
      if (response.status == false) {
        VerifyotpErrorState(error: response.message);
      } else {
        emit(VerifyotpSuccessState(resetPassVerifyOtpEntity: response));
      }
    });
  }

  Future<void> _resetPasswardCode(
      ResetPasswardEvent event, Emitter<ResetPassState> emit) async {
    emit(ResetPasswardLoadingState());

    final result = await _resetPasswardUseCase(ResetPassParams(
        otpId: event.otpId,
        accId: event.accId,
        subVendorID: event.subVendorID,
        passward: event.passward));

    result.fold((failure) {
      emit(ResetPasswardErrorState(error: _mapFailureToMessage(failure)));
    }, (response) {
      if (response.status == false) {
        ResetPasswardErrorState(error: response.message);
      } else {
        emit(ResetPasswardSuccessState(resetPasswardEntity: response));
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
