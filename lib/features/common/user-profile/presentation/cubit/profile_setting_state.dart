part of 'profile_setting_cubit.dart';

sealed class ProfileSettingState extends Equatable {
  const ProfileSettingState();

  @override
  List<Object> get props => [];
}

/// Initial state when no page is selected
final class ProfileSettingInitial extends ProfileSettingState {}

/// State to represent the selected sidebar page
final class ProfileSettingPageSelected extends ProfileSettingState {
  final SidebarState sidebarState;

  const ProfileSettingPageSelected(this.sidebarState);

  @override
  List<Object> get props => [sidebarState];
}
