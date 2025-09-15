import 'package:dartz/dartz.dart';
import 'package:xeno_flutter_frontend/core/error/failures.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/entities/auth_response.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthResponse>> login(String email, String password);
  Future<Either<Failure, AuthResponse>> register(String email, String password, String name, String shopDomain);
  Future<Either<Failure, void>> logout();
}
