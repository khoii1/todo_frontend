import 'package:dartz/dartz.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<String, User>> register({
    required String email,
    required String password,
    String? fullName,
  }) async {
    try {
      final data = await _remoteDataSource.register(
        email: email,
        password: password,
        fullName: fullName,
      );
      final userData = data['user'] as Map<String, dynamic>;
      // Convert _id to id if needed
      if (userData.containsKey('_id') && !userData.containsKey('id')) {
        userData['id'] = userData['_id'].toString();
      }
      return Right(User.fromJson(userData));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, User>> login({
    required String email,
    required String password,
  }) async {
    try {
      final data = await _remoteDataSource.login(
        email: email,
        password: password,
      );
      final userData = data['user'] as Map<String, dynamic>;
      // Convert _id to id if needed
      if (userData.containsKey('_id') && !userData.containsKey('id')) {
        userData['id'] = userData['_id'].toString();
      }
      return Right(User.fromJson(userData));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, User>> getProfile() async {
    try {
      final data = await _remoteDataSource.getProfile();
      // Convert _id to id if needed
      if (data.containsKey('_id') && !data.containsKey('id')) {
        data['id'] = data['_id'].toString();
      }
      return Right(User.fromJson(data));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> logout() async {
    try {
      await _remoteDataSource.logout();
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}

