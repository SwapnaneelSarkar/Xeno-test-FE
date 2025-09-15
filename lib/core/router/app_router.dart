import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:xeno_flutter_frontend/features/auth/presentation/pages/login_page.dart';
import 'package:xeno_flutter_frontend/features/auth/presentation/pages/register_page.dart';
import 'package:xeno_flutter_frontend/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:xeno_flutter_frontend/features/orders/presentation/pages/orders_page.dart';
import 'package:xeno_flutter_frontend/features/products/presentation/pages/products_page.dart';
import 'package:xeno_flutter_frontend/features/customers/presentation/pages/customers_page.dart';
import 'package:xeno_flutter_frontend/features/webhooks/presentation/pages/webhook_events_page.dart';
import 'package:xeno_flutter_frontend/features/health/presentation/pages/system_health_page.dart';
import 'package:xeno_flutter_frontend/core/widgets/main_layout.dart';
import 'package:xeno_flutter_frontend/core/widgets/error_page.dart';
import 'package:xeno_flutter_frontend/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:xeno_flutter_frontend/features/auth/presentation/bloc/auth_state.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    errorBuilder: (context, state) => ErrorPage(error: state.error.toString()),
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      ShellRoute(
        builder: (context, state, child) => MainLayout(child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardPage(),
          ),
          GoRoute(
            path: '/orders',
            builder: (context, state) => const OrdersPage(),
          ),
          GoRoute(
            path: '/products',
            builder: (context, state) => const ProductsPage(),
          ),
          GoRoute(
            path: '/customers',
            builder: (context, state) => const CustomersPage(),
          ),
          GoRoute(
            path: '/webhook-events',
            builder: (context, state) => const WebhookEventsPage(),
          ),
          GoRoute(
            path: '/system-health',
            builder: (context, state) => const SystemHealthPage(),
          ),
        ],
      ),
      GoRoute(
        path: '/error',
        builder: (context, state) => ErrorPage(
          error: state.uri.queryParameters['message'] ?? 'Page not found',
        ),
      ),
    ],
    redirect: (context, state) {
      final isLoginRoute = state.uri.path == '/login';
      final isRegisterRoute = state.uri.path == '/register';
      final isAuthRoute = isLoginRoute || isRegisterRoute;
      
      // Get the current authentication state
      final authBloc = context.read<AuthBloc>();
      final authState = authBloc.state;
      
      // If user is authenticated and trying to access auth routes, redirect to dashboard
      if (authState is AuthAuthenticated && isAuthRoute) {
        return '/dashboard';
      }
      
      // If user is not authenticated and trying to access protected routes, redirect to login
      if (authState is AuthUnauthenticated && !isAuthRoute) {
        return '/login';
      }
      
      // If user is loading, stay on current route
      if (authState is AuthLoading) {
        return null;
      }
      
      // If user is authenticated and accessing protected routes, allow access
      if (authState is AuthAuthenticated && !isAuthRoute) {
        return null;
      }
      
      // If user is not authenticated and accessing auth routes, allow access
      if (authState is AuthUnauthenticated && isAuthRoute) {
        return null;
      }
      
      return null; // No redirect needed
    },
  );
}
