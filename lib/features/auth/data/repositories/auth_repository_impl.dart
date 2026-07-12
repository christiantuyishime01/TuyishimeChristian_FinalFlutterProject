import 'package:firebase_auth/firebase_auth.dart';
import 'package:dartz/dartz.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource dataSource;

  AuthRepositoryImpl(this.dataSource);

  @override
  Stream<UserEntity?> get authStateChanges {
    return dataSource.userStream.map((firebaseUser) {
      if (firebaseUser == null) return null;
      return UserEntity(
        uid: firebaseUser.uid,
        email: firebaseUser.email ?? '',
        name: firebaseUser.displayName,
      );
    });
  }

  @override
  Future<Either<String, UserEntity>> signInWithEmail(
    String email,
    String password,
  ) async {
    try {
      final credential = await dataSource.signInWithEmail(email, password);
      final firebaseUser = credential.user!;
      final userData = await dataSource.getUserFromFirestore(firebaseUser.uid);

      final userEntity = UserEntity(
        uid: firebaseUser.uid,
        email: firebaseUser.email ?? '',
        name: userData?['name'] ?? firebaseUser.displayName,
        role: userData?['role'],
        isVerified: userData?['isVerified'] ?? false,
        profileImageUrl: userData?['profileImageUrl'],
        skills: List<String>.from(userData?['skills'] ?? []),
      );
      return Right(userEntity);
    } on FirebaseAuthException catch (e) {
      return Left(_mapFirebaseError(e));
    } catch (e) {
      return Left('An unexpected error occurred. Please try again.');
    }
  }

  @override
  Future<Either<String, UserEntity>> signUpWithEmail(
    String email,
    String password,
    String name,
    String role,
  ) async {
    try {
      final credential = await dataSource.signUpWithEmail(email, password);
      final firebaseUser = credential.user!;

      await dataSource.saveUserToFirestore(
        uid: firebaseUser.uid,
        email: email,
        name: name,
        role: role,
      );

      final userEntity = UserEntity(
        uid: firebaseUser.uid,
        email: email,
        name: name,
        role: role,
        isVerified: false,
      );

      return Right(userEntity);
    } on FirebaseAuthException catch (e) {
      return Left(_mapFirebaseError(e));
    } catch (e) {
      return Left('An unexpected error occurred. Please try again.');
    }
  }

  @override
  Future<Either<String, void>> signOut() async {
    try {
      await dataSource.signOut();
      return const Right(null);
    } catch (e) {
      return Left('Failed to sign out. Please try again.');
    }
  }

  @override
  Future<Either<String, UserEntity>> getCurrentUser() async {
    try {
      final firebaseUser = FirebaseAuth.instance.currentUser;
      if (firebaseUser == null) return Left('No user logged in.');

      final userData = await dataSource.getUserFromFirestore(firebaseUser.uid);
      return Right(
        UserEntity(
          uid: firebaseUser.uid,
          email: firebaseUser.email ?? '',
          name: userData?['name'] ?? firebaseUser.displayName,
          role: userData?['role'],
          isVerified: userData?['isVerified'] ?? false,
          profileImageUrl: userData?['profileImageUrl'],
          skills: List<String>.from(userData?['skills'] ?? []),
        ),
      );
    } catch (e) {
      return Left('Failed to get current user.');
    }
  }

  String _mapFirebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No user found with this email.';
      case 'wrong-password':
        return 'Incorrect password.';
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'invalid-email':
        return 'Invalid email format.';
      case 'weak-password':
        return 'Password is too weak. Use at least 6 characters.';
      default:
        return e.message ?? 'Authentication failed.';
    }
  }
}
