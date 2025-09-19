// ignore_for_file: public_member_api_docs, sort_constructors_first, must_be_immutable
part of 'registration_bloc.dart';

abstract class RegistrationState extends Equatable {
  @override
  List<Object?> get props => [];
}

// Initial state with index set to 0
class IndexInitialState extends RegistrationState {}

class RegistrationLoadingState extends RegistrationState {}

class RegistrationSuccessState extends RegistrationState {
  RegistrationEntity registrationEntity;
  RegistrationSuccessState({
    required this.registrationEntity,
  });
}

class RegistrationFailuirState extends RegistrationState {
  final String message;

  RegistrationFailuirState({required this.message});
}
