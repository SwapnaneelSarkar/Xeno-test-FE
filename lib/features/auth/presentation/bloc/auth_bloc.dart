import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:xeno_flutter_frontend/core/storage/token_storage.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/usecases/login_usecase.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/usecases/register_usecase.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/usecases/logout_usecase.dart';
import 'package:xeno_flutter_frontend/features/auth/presentation/bloc/auth_event.dart';
import 'package:xeno_flutter_frontend/features/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final LogoutUseCase logoutUseCase;
  final TokenStorage tokenStorage;
  
  AuthBloc({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logoutUseCase,
    required this.tokenStorage,
  }) : super(AuthInitial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<AuthLoginRequested>(_onAuthLoginRequested);
    on<AuthRegisterRequested>(_onAuthRegisterRequested);
    on<AuthLogoutRequested>(_onAuthLogoutRequested);
  }
  
  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    debugPrint('🔍 AUTH BLOC: Auth check requested');
    emit(AuthLoading());
    
    final hasToken = await tokenStorage.hasToken();
    debugPrint('🔍 AUTH BLOC: Token check result: $hasToken');
    
    if (hasToken) {
      try {
        // Try to get stored user data
        final user = await tokenStorage.getUser();
        if (user != null) {
          debugPrint('🔍 AUTH BLOC: User data found, emitting authenticated');
          if (!emit.isDone) {
            emit(AuthAuthenticated(user));
          }
        } else {
          debugPrint('🔍 AUTH BLOC: No user data found, clearing token');
          await tokenStorage.clearAll();
          if (!emit.isDone) {
            emit(AuthUnauthenticated());
          }
        }
      } catch (e) {
        debugPrint('🔍 AUTH BLOC: Error retrieving user data: $e');
        await tokenStorage.clearAll();
        if (!emit.isDone) {
          emit(AuthUnauthenticated());
        }
      }
    } else {
      debugPrint('🔍 AUTH BLOC: No token found, emitting unauthenticated');
      if (!emit.isDone) {
        emit(AuthUnauthenticated());
      }
    }
  }
  
  Future<void> _onAuthLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    debugPrint('🔐 AUTH BLOC: Login requested');
    debugPrint('   Email: ${event.email}');
    emit(AuthLoading());
    
    final result = await loginUseCase(event.email, event.password);
    
    await result.fold(
      (failure) async {
        debugPrint('❌ AUTH BLOC: Login failed - ${failure.message}');
        if (!emit.isDone) {
          emit(AuthError(failure.message));
        }
      },
        (authResponse) async {
          debugPrint('✅ AUTH BLOC: Login successful');
          final user = authResponse.user;
          final token = authResponse.token;
          debugPrint('   User: ${user.email}');
          debugPrint('   Token: ${token.substring(0, 10)}...');
          await tokenStorage.saveToken(token);
          await tokenStorage.saveUser(user);
          if (!emit.isDone) {
            emit(AuthAuthenticated(user));
          }
        },
    );
  }
  
  Future<void> _onAuthRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    debugPrint('📝 AUTH BLOC: Registration requested');
    debugPrint('   Email: ${event.email}');
    debugPrint('   Name: ${event.name}');
    debugPrint('   Shop Domain: ${event.shopDomain}');
    emit(AuthLoading());
    
    final result = await registerUseCase(event.email, event.password, event.name, event.shopDomain);
    
    await result.fold(
      (failure) async {
        debugPrint('❌ AUTH BLOC: Registration failed - ${failure.message}');
        if (!emit.isDone) {
          emit(AuthError(failure.message));
        }
      },
        (authResponse) async {
          debugPrint('✅ AUTH BLOC: Registration successful');
          final user = authResponse.user;
          final token = authResponse.token;
          debugPrint('   User: ${user.email}');
          debugPrint('   Token: ${token.substring(0, 10)}...');
          await tokenStorage.saveToken(token);
          await tokenStorage.saveUser(user);
          if (!emit.isDone) {
            emit(AuthAuthenticated(user));
          }
        },
    );
  }
  
  Future<void> _onAuthLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    debugPrint('🚪 AUTH BLOC: Logout requested');
    emit(AuthLoading());
    
    final result = await logoutUseCase();
    
    result.fold(
      (failure) {
        debugPrint('❌ AUTH BLOC: Logout failed - ${failure.message}');
        emit(AuthError(failure.message));
      },
      (_) async {
        debugPrint('✅ AUTH BLOC: Logout successful');
        await tokenStorage.clearAll();
        if (!emit.isDone) {
          emit(AuthUnauthenticated());
        }
      },
    );
  }
}
