import 'package:dartz/dartz.dart';
import 'package:xeno_flutter_frontend/core/error/failures.dart';
import 'package:xeno_flutter_frontend/core/error/exceptions.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/entities/auth_response.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/entities/user.dart';
import 'package:xeno_flutter_frontend/features/auth/domain/repositories/auth_repository.dart';
import 'package:xeno_flutter_frontend/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:xeno_flutter_frontend/features/auth/data/models/auth_response_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  
  AuthRepositoryImpl(this.remoteDataSource);
  
  @override
  Future<Either<Failure, AuthResponse>> login(String email, String password) async {
    try {
      final result = await remoteDataSource.login(email, password);
      final authResponse = _convertModelToEntity(result);
      return Right(authResponse);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, AuthResponse>> register(String email, String password, String name, String shopDomain) async {
    try {
      final result = await remoteDataSource.register(email, password, name, shopDomain);
      final authResponse = _convertModelToEntity(result);
      return Right(authResponse);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await remoteDataSource.logout();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
  
  AuthResponse _convertModelToEntity(AuthResponseModel model) {
    if (model.token == null || model.user == null) {
      throw ServerException('Invalid authentication response: missing token or user data');
    }
    
    return AuthResponse(
      token: model.token!,
      user: User(
        id: model.user!.id,
        email: model.user!.email,
        name: model.user!.name,
        createdAt: model.user!.createdAt,
      ),
    );
  }
}
