import 'package:dartz/dartz.dart';
import '../entities/user_entity.dart';

/// Abstract interface – the Domain layer doesn't care where the data comes from.
abstract class AuthRepository {
  Stream<UserEntity?> get authStateChanges;
  Future<Either<String, UserEntity>> signInWithEmail(
    String email,
    String password,
  );
  Future<Either<String, UserEntity>> signUpWithEmail(
    String email,
    String password,
    String name,
    String role,
  );
  Future<Either<String, void>> signOut();
  Future<Either<String, UserEntity>> getCurrentUser();
}
