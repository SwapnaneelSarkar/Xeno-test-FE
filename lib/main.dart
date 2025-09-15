import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:xeno_flutter_frontend/core/di/injection_container.dart';
import 'package:xeno_flutter_frontend/core/router/app_router.dart';
import 'package:xeno_flutter_frontend/core/theme/app_theme.dart';
import 'package:xeno_flutter_frontend/core/widgets/auth_guard.dart';
import 'package:xeno_flutter_frontend/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:xeno_flutter_frontend/features/auth/presentation/bloc/auth_event.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();
  runApp(const XenoApp());
}

class XenoApp extends StatelessWidget {
  const XenoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<AuthBloc>()..add(AuthCheckRequested()),
        ),
      ],
      child: AuthWrapper(
        child: MaterialApp.router(
          title: 'Xeno FDE Dashboard',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.system,
          routerConfig: AppRouter.router,
          debugShowCheckedModeBanner: false,
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
              child: child!,
            );
          },
        ),
      ),
    );
  }
}
