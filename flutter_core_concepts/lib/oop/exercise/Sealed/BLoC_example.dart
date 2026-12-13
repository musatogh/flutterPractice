// 1. EVENTS (Inputs from UI)
sealed class AuthEvent {}

class LoginSubmitted extends AuthEvent {
  final String email;
  final String password;
  LoginSubmitted(this.email, this.password);
}

class LogoutRequested extends AuthEvent {}

// 2. STATES (Outputs to UI)
sealed class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthLoaded extends AuthState {
  final String user;
  AuthLoaded(this.user);
}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}

// 3. INSIDE THE BLOC (Event -> State)
AuthState handleEvent(AuthEvent event) {
  return switch (event) {
    LoginSubmitted(:final email, :final password) when password == "1234" =>
      AuthLoaded(email),
    LoginSubmitted() => AuthError("Invalid password"),
    LogoutRequested() => AuthInitial(),
  };
}

// 4. INSIDE THE UI (State -> Screen)
String buildScreen(AuthState state) {
  return switch (state) {
    AuthInitial() => "Show Login Form",
    AuthLoading() => "Show Loading Spinner",
    AuthLoaded(:final user) => "Show Home Screen for $user",
    AuthError(:final message) => "Show Error Banner: $message",
  };
}

void main() {
  var state = handleEvent(LoginSubmitted("toghrul@mail.com", "1234"));
  print(buildScreen(state)); // Show Home Screen for toghrul@mail.com
}
