// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: must_be_immutable

part of 'login_user_bloc.dart';

sealed class LoginUserState extends Equatable {
  const LoginUserState();

  @override
  List<Object> get props => [];
}

final class LoginUserInitial extends LoginUserState {}

class LoginLoadingState extends LoginUserState {}

class LoginSuccessState extends LoginUserState {
  LoginEntity loginEntity;
  LoginSuccessState({required this.loginEntity});
}

class LoginFailureState extends LoginUserState {
  String message;
  LoginFailureState({
    required this.message,
  });
}

/////  LOGIN MOBILE PAGE CHECK BOX REMEMBER ME EVENT

class RememberMeToggledState extends LoginUserState {
  final bool isRememberMeChecked;

  const RememberMeToggledState({required this.isRememberMeChecked});

  @override
  List<Object> get props => [isRememberMeChecked];
}

// =================   GET VENDOR PROFILES BY ID

class GetProfilesByIdLoading extends LoginUserState {}

class GetProfilesByIdSuccess extends LoginUserState {
  final GetProfileByIdEntity getProfileByIdEntity;

  const GetProfilesByIdSuccess({required this.getProfileByIdEntity});

  @override
  List<Object> get props => [getProfileByIdEntity];
}

class GetProfilesByIdFailure extends LoginUserState {
  final String error;

  const GetProfilesByIdFailure({required this.error});

  @override
  List<Object> get props => [error];
}
