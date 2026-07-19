abstract class RegisterEvent {}

class RegisterSubmitted extends RegisterEvent {
  final String name;
  final String email;

  RegisterSubmitted({required this.name, required this.email});
}
