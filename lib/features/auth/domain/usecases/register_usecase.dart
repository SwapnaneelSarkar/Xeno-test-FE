import 'package:dartz/dartz.dart';
import 'package:xeno_flutter_frontend/core/error/failures.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/entities/auth_response.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;
  
  RegisterUseCase(this.repository);
  
  Future<Either<Failure, AuthResponse>> call(String email, String password, String name, String shopDomain) {
    return repository.register(email, password, name, shopDomain);
  }
}
