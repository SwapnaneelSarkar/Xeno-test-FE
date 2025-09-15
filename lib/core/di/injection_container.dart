import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:xeno_flutter_frontend/core/network/api_service.dart';
import 'package:xeno_flutter_frontend/core/storage/token_storage.dart';
import 'package:xeno_flutter_frontend/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:xeno_flutter_frontend/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/repositories/auth_repository.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/usecases/login_usecase.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/usecases/register_usecase.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/usecases/logout_usecase.dart';
import 'package:xeno_flutter_frontend/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:xeno_flutter_frontend/features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'package:xeno_flutter_frontend/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:xeno_flutter_frontend/features/orders/data/datasources/orders_remote_datasource.dart';
import 'package:xeno_flutter_frontend/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:xeno_flutter_frontend/features/products/data/datasources/products_remote_datasource.dart';
import 'package:xeno_flutter_frontend/features/products/presentation/bloc/products_bloc.dart';
import 'package:xeno_flutter_frontend/features/customers/data/datasources/customers_remote_datasource.dart';
import 'package:xeno_flutter_frontend/features/customers/presentation/bloc/customers_bloc.dart';
import 'package:xeno_flutter_frontend/features/webhooks/data/datasources/webhooks_remote_datasource.dart';
import 'package:xeno_flutter_frontend/features/webhooks/presentation/bloc/webhooks_bloc.dart';
import 'package:xeno_flutter_frontend/features/health/data/datasources/health_remote_datasource.dart';
import 'package:xeno_flutter_frontend/features/health/presentation/bloc/health_bloc.dart';

final getIt = GetIt.instance;

Future<void> initializeDependencies() async {
  // External dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  const secureStorage = FlutterSecureStorage();
  
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);
  getIt.registerSingleton<FlutterSecureStorage>(secureStorage);
  
  // Core
  getIt.registerSingleton<TokenStorage>(
    TokenStorage(getIt<FlutterSecureStorage>(), getIt<SharedPreferences>()),
  );
  
  getIt.registerSingleton<ApiService>(
    ApiService(tokenStorage: getIt<TokenStorage>()),
  );
  
  // Auth
  getIt.registerSingleton<AuthRemoteDataSource>(
    AuthRemoteDataSourceImpl(getIt<ApiService>()),
  );
  
  getIt.registerSingleton<AuthRepository>(
    AuthRepositoryImpl(getIt<AuthRemoteDataSource>()),
  );
  
  getIt.registerSingleton<LoginUseCase>(
    LoginUseCase(getIt<AuthRepository>()),
  );
  
  getIt.registerSingleton<RegisterUseCase>(
    RegisterUseCase(getIt<AuthRepository>()),
  );
  
  getIt.registerSingleton<LogoutUseCase>(
    LogoutUseCase(getIt<AuthRepository>()),
  );
  
  getIt.registerSingleton<AuthBloc>(
    AuthBloc(
      loginUseCase: getIt<LoginUseCase>(),
      registerUseCase: getIt<RegisterUseCase>(),
      logoutUseCase: getIt<LogoutUseCase>(),
      tokenStorage: getIt<TokenStorage>(),
    ),
  );
  
  // Dashboard
  getIt.registerSingleton<DashboardRemoteDataSource>(
    DashboardRemoteDataSourceImpl(getIt<ApiService>()),
  );
  
  getIt.registerFactory<DashboardBloc>(
    () => DashboardBloc(dataSource: getIt<DashboardRemoteDataSource>()),
  );
  
  // Orders
  getIt.registerSingleton<OrdersRemoteDataSource>(
    OrdersRemoteDataSourceImpl(getIt<ApiService>()),
  );
  
  getIt.registerFactory<OrdersBloc>(
    () => OrdersBloc(dataSource: getIt<OrdersRemoteDataSource>()),
  );
  
  // Products
  getIt.registerSingleton<ProductsRemoteDataSource>(
    ProductsRemoteDataSourceImpl(getIt<ApiService>()),
  );
  
  getIt.registerFactory<ProductsBloc>(
    () => ProductsBloc(dataSource: getIt<ProductsRemoteDataSource>()),
  );
  
  // Customers
  getIt.registerSingleton<CustomersRemoteDataSource>(
    CustomersRemoteDataSourceImpl(getIt<ApiService>()),
  );
  
  getIt.registerFactory<CustomersBloc>(
    () => CustomersBloc(dataSource: getIt<CustomersRemoteDataSource>()),
  );
  
  // Webhooks
  getIt.registerSingleton<WebhooksRemoteDataSource>(
    WebhooksRemoteDataSourceImpl(getIt<ApiService>()),
  );
  
  getIt.registerFactory<WebhooksBloc>(
    () => WebhooksBloc(dataSource: getIt<WebhooksRemoteDataSource>()),
  );
  
  // Health
  getIt.registerSingleton<HealthRemoteDataSource>(
    HealthRemoteDataSourceImpl(getIt<ApiService>()),
  );
  
  getIt.registerFactory<HealthBloc>(
    () => HealthBloc(dataSource: getIt<HealthRemoteDataSource>()),
  );
}
