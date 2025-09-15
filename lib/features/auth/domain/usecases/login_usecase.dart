import 'package:dartz/dartz.dart';
import 'package:xeno_flutter_frontend/core/error/failures.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/entities/auth_response.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;
  
  LoginUseCase(this.repository);
  
  Future<Either<Failure, AuthResponse>> call(String email, String password) {
    return repository.login(email, password);
  }
}
