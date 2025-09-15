import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:xeno_flutter_frontend/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:xeno_flutter_frontend/features/auth/presentation/bloc/auth_state.dart';

class AuthWrapper extends StatelessWidget {
  final Widget child;
  
  const AuthWrapper({
    super.key,
    required this.child,
  });
  
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        // Show loading indicator while checking authentication
        if (state is AuthLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        
        // Show the requested page - let the router handle redirects
        return child;
      },
    );
  }
}
