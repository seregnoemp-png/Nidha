// auth_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:newasapp/presentatation/auth/login/provider/loginState.dart';
import 'package:newasapp/services/AuthServices.dart';


// Service provider
final authServicesProvider = Provider<AuthServices>((ref) => AuthServices());

// State notifier provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.watch(authServicesProvider));
});

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthServices _authServices;

  AuthNotifier(this._authServices) : super(const AuthState());

  Future<void> login(String username, String password) async {
    // Set loading
    state = state.copyWith(status: AuthStatus.loading, errorMessage: null);

    try {
      final token = await _authServices.login(username, password);
      state = state.copyWith(
        status: AuthStatus.authenticated,
        token: token,
      );
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.error,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  void logout() {
    state = const AuthState(); // Reset to initial
  }
}