import 'package:dartz/dartz.dart';
import 'package:xeno_flutter_frontend/core/error/failures.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/repositories/auth_repository.dart';

class LogoutUseCase {
  final AuthRepository repository;
  
  LogoutUseCase(this.repository);
  
  Future<Either<Failure, void>> call() {
    return repository.logout();
  }
}
