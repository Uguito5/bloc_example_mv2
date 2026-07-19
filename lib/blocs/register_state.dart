import 'package:bloc_example/models/user.dart';

abstract class RegisterState {}

class RegisterInitial extends RegisterState {}

class RegisterLoading extends RegisterState {}

class RegisterSuccess extends RegisterState {
  final User registeredUser;
  RegisterSuccess({required this.registeredUser});
}

class RegisterError extends RegisterState {
  final String message;
  RegisterError({required this.message});
}
