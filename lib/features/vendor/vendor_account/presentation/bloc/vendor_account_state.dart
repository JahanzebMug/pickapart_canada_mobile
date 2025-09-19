part of 'vendor_account_bloc.dart';

sealed class VendorAccountState extends Equatable {
  const VendorAccountState();

  @override
  List<Object> get props => [];
}

final class VendorAccountInitial extends VendorAccountState {}

// =================   GET VENDOR PROFILES STATES

class GetVendorProfilesLoading extends VendorAccountState {}

class GetVendorProfilesSuccess extends VendorAccountState {
  final VendorProfileResponseEntity vendorProfileResponseEntity;

  const GetVendorProfilesSuccess({required this.vendorProfileResponseEntity});

  @override
  List<Object> get props => [vendorProfileResponseEntity];
}

class GetVendorProfilesFailure extends VendorAccountState {
  final String error;

  const GetVendorProfilesFailure({required this.error});

  @override
  List<Object> get props => [error];
}

// =================   GET VENDOR PROFILES BY ID

class GetProfilesByIdLoading extends VendorAccountState {}

class GetProfilesByIdSuccess extends VendorAccountState {
  final GetProfileByIdEntity getProfileByIdEntity;

  const GetProfilesByIdSuccess({required this.getProfileByIdEntity});

  @override
  List<Object> get props => [getProfileByIdEntity];
}

class GetProfilesByIdFailure extends VendorAccountState {
  final String error;

  const GetProfilesByIdFailure({required this.error});

  @override
  List<Object> get props => [error];
}
