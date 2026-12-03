import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/api_service.dart';
import 'auth_state.dart';

// ============================================================
// AUTH CUBIT SIPUSTAKA (SESI OFFLINE DI SQLITE)
// ============================================================
class AuthCubit extends Cubit<AuthState> {
  final ApiService api;

  AuthCubit(this.api) : super(const AuthState(isChecking: true));

  Future<void> checkLogin() async {
    final token = await api.getToken();
    if (token == null) {
      emit(const AuthState());
      return;
    }
    final savedUser = await api.db.getSessionUser();
    try {
      final user = await api.getMe();
      await api.db.updateSessionUser(user);
      emit(AuthState(user: user));
    } on ApiException catch (e) {
      if (e.statusCode == 401) {
        await api.removeToken();
        emit(AuthState(message: e.message, isError: true));
      } else {
        // Offline / server mati: pertahankan login menggunakan data SQLite
        emit(AuthState(user: savedUser));
      }
    }
  }

  Future<bool> login(String email, String password) async {
    emit(const AuthState(isLoading: true));
    try {
      final user = await api.login(email, password);
      emit(AuthState(
        user: user,
        message: 'Login berhasil. Selamat datang, ${user.name}!',
      ));
      return true;
    } on ApiException catch (e) {
      emit(AuthState(message: e.message, isError: true));
      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    emit(const AuthState(isLoading: true));
    try {
      await api.register(name, email, password);
      emit(const AuthState(
        message: 'Registrasi berhasil, silakan login terlebih dahulu',
      ));
      return true;
    } on ApiException catch (e) {
      emit(AuthState(message: e.message, isError: true));
      return false;
    }
  }

  Future<void> logout() async {
    emit(AuthState(user: state.user, isLoading: true));
    try {
      await api.logout();
    } on ApiException {
      // Sesi SQLite tetap terhapus di ApiService.logout().
    }
    emit(const AuthState(message: 'Logout berhasil. Sampai jumpa'));
  }
}
