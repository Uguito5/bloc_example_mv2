import 'package:bloc_example/models/user.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'register_event.dart';
import 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  RegisterBloc() : super(RegisterInitial()) {
    on<RegisterSubmitted>((event, emit) async {
      emit(RegisterLoading());

      try {
        // Simulamos un retraso de red de 2 segundos
        await Future.delayed(const Duration(seconds: 2));

        if (event.name.isEmpty || event.email.isEmpty) {
          throw Exception("Por favor, rellena todos los campos.");
        }

        final newUser = User(name: event.name, email: event.email);
        emit(RegisterSuccess(registeredUser: newUser));
      } catch (e) {
        emit(
          RegisterError(message: e.toString().replaceAll("Exception: ", "")),
        );
      }
    });
  }
}
