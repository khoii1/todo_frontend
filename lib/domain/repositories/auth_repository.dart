import 'package:dartz/dartz.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<Either<String, User>> register({
    required String email,
    required String password,
    String? fullName,
  });

  Future<Either<String, User>> login({
    required String email,
    required String password,
  });

  Future<Either<String, User>> getProfile();

  Future<Either<String, void>> logout();
}

