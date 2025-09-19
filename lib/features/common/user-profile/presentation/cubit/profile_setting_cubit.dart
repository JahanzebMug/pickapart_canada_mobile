import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'profile_setting_state.dart';

enum SidebarState {
  bussinessInformation,

  accountManagment,
  updateNormalUser,
  createAccount,
  perosnalInformation,
  bussinessDetails,
  generateProfileInformationGarage,
  updateUserProfileGarage,
  checkVerificationSection,
  resetPassward,
  resetPasswardVerificationCode,
  setnewPassward,

  // VENDOR
  vendorGneratedProfileData,
  editVendorProfile,
  allVendorProfiles,
  allVendorProfileForEdit
}

class ProfileSettingCubit extends Cubit<ProfileSettingState> {
  ProfileSettingCubit()
      : super(const ProfileSettingPageSelected(
          SidebarState.perosnalInformation,
        ));

  void selectPage(SidebarState sidebarState) {
    emit(ProfileSettingPageSelected(sidebarState));
  }
}
