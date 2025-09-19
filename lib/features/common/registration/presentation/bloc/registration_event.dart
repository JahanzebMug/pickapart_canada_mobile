part of 'registration_bloc.dart';

abstract class RegistrationEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

final class UserRegistrationEvent extends RegistrationEvent {
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String password;
  final String accountType;
  final String fcmToken;

  UserRegistrationEvent(
      {required this.firstName,
      required this.lastName,
      required this.email,
      required this.phone,
      required this.password,
      required this.accountType,
      required this.fcmToken});

  @override
  List<Object?> get props =>
      [firstName, lastName, email, phone, password, fcmToken];
}
