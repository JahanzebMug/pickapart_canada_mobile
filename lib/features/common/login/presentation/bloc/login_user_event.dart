// ignore_for_file: prefer_const_constructors_in_immutables, must_be_immutable

part of 'login_user_bloc.dart';

sealed class LoginUserEvent extends Equatable {
  const LoginUserEvent();

  @override
  List<Object> get props => [];
}

final class LoginEvent extends LoginUserEvent {
  final String email;
  final String passward;
  final String accId;

  LoginEvent(
      {required this.email, required this.passward, required this.accId});

  @override
  List<Object> get props => [email, passward, accId];
}

/////  LOGIN MOBILE PAGE CHECK BOX REMEMBER ME EVENT
final class ToggleRememberMeEvent extends LoginUserEvent {}

final class GetProfileByIdEvent extends LoginUserEvent {
  String accountId;

  GetProfileByIdEvent({
    required this.accountId,
  });
}
