import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/user.dart';
import '../../../domain/repositories/auth_repository.dart';
import '../../../initializer/injection.dart';
import '../../../shared/services/fcm_service.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository = getIt<AuthRepository>();

  AuthBloc() : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<RegisterRequested>(_onRegisterRequested);
    on<GetProfileRequested>(_onGetProfileRequested);
    on<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _authRepository.login(
      email: event.email,
      password: event.password,
    );
    result.fold(
      (error) => emit(AuthError(error)),
      (user) {
        // Save FCM token after successful login
        FCMService().saveTokenToBackend();
        emit(AuthAuthenticated(user));
      },
    );
  }

  Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _authRepository.register(
      email: event.email,
      password: event.password,
      fullName: event.fullName,
    );
    result.fold(
      (error) => emit(AuthError(error)),
      (user) {
        // Save FCM token after successful registration
        FCMService().saveTokenToBackend();
        emit(AuthAuthenticated(user));
      },
    );
  }

  Future<void> _onGetProfileRequested(
    GetProfileRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _authRepository.getProfile();
    result.fold(
      (error) => emit(AuthError(error)),
      (user) {
        // Save FCM token after successful profile fetch (auto-login)
        FCMService().saveTokenToBackend();
        emit(AuthAuthenticated(user));
      },
    );
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    // Always logout regardless of result - clear token and go to login
    await _authRepository.logout();
    emit(AuthUnauthenticated());
  }
}

