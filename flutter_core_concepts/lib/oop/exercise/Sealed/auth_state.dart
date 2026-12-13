// File: auth_state.dart
sealed class AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final String username;
  AuthSuccess(this.username);
}

class AuthFailure extends AuthState {
  final String errorMessage;
  AuthFailure(this.errorMessage);
}

// Your UI builder reacts safely to every possible state
String buildScreenUI(AuthState state) {
  return switch (state) {
    AuthLoading() => "Showing CircularProgressIndicator...",
    AuthSuccess(username: var user) => "Welcome back, $user!",
    AuthFailure(errorMessage: var err) => "Login failed: $err",
  };
}

void main() {
  print(buildScreenUI(AuthLoading()));
  print(buildScreenUI(AuthSuccess("Toghrul")));
  print(buildScreenUI(AuthFailure("Invalid password")));
}
