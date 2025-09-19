// ignore_for_file: must_be_immutable

part of 'vendor_account_bloc.dart';

sealed class VendorAccountEvent extends Equatable {
  const VendorAccountEvent();

  @override
  List<Object> get props => [];
}

final class GetVendorProfileEvent extends VendorAccountEvent {
  String accountId;
  String? vendorID;
  GetVendorProfileEvent({
    required this.accountId,
    this.vendorID,
  });
}

final class GetProfileByIdEvent extends VendorAccountEvent {
  String accountId;

  GetProfileByIdEvent({
    required this.accountId,
  });
}
