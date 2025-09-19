import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/get_profile_by_id_entity.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/vendor_profile_entity.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/use_cases/get_profile_by_id_usecase.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/use_cases/vendor_profiles_usecase.dart';

part 'vendor_account_event.dart';
part 'vendor_account_state.dart';

class VendorAccountBloc extends Bloc<VendorAccountEvent, VendorAccountState> {
  final VendorProfilesUseCase _vendorProfilesUseCase;

  final GetProfileByIdUseCase _byIdUseCase;
  VendorAccountBloc(
      {required VendorProfilesUseCase vendorProfilesUseCase,
      required GetProfileByIdUseCase byIdUseCase})
      : _vendorProfilesUseCase = vendorProfilesUseCase,
        _byIdUseCase = byIdUseCase,
        super(VendorAccountInitial()) {
    on<GetVendorProfileEvent>(_getVendorProfile);
    on<GetProfileByIdEvent>(_getProfileById);
  }

  FutureOr<void> _getVendorProfile(
      GetVendorProfileEvent event, Emitter<VendorAccountState> emit) async {
    emit(GetVendorProfilesLoading());

    final result = await _vendorProfilesUseCase(VendorProfilesParams(
        accountId: event.accountId, vendorId: event.vendorID));

    result.fold(
      (failure) {
        emit(GetVendorProfilesFailure(error: _mapFailureToMessage(failure)));
      },
      (res) async {
        if (res.status == false) {
          emit(GetVendorProfilesFailure(error: res.message));
        } else {
          emit(GetVendorProfilesSuccess(vendorProfileResponseEntity: res));
        }
      },
    );
    return null;
  }

  FutureOr<void> _getProfileById(
      GetProfileByIdEvent event, Emitter<VendorAccountState> emit) async {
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
