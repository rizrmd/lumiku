import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/user.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<CheckAuthStatus>(_onCheckAuthStatus);
    on<Login>(_onLogin);
    on<Logout>(_onLogout);
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatus event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    // Simulate checking auth status
    await Future.delayed(const Duration(seconds: 1));
    
    // For demo, create a mock user
    final mockUser = User(
      id: '1',
      name: 'Bunda Maya',
      email: 'bundamaya@email.com',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      preferences: const UserPreferences(),
    );
    
    emit(AuthAuthenticated(user: mockUser));
  }

  Future<void> _onLogin(
    Login event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    // Simulate login
    await Future.delayed(const Duration(seconds: 1));
    
    final mockUser = User(
      id: '1',
      name: 'Bunda Maya',
      email: event.email,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      preferences: const UserPreferences(),
    );
    
    emit(AuthAuthenticated(user: mockUser));
  }

  Future<void> _onLogout(
    Logout event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(AuthUnauthenticated());
  }
}