import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:task_easacc/features/auth/data/sources/firebase_auth_services.dart';

class AuthRepo {
  final FirebaseAuthService authService;

  AuthRepo(this.authService);

  Future<Either<String, UserCredential>> signInWithGoogle() async {
    try {
      final user = await authService.signInWithGoogle();
      return Right(user!);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, UserCredential>> signInWithFacebook() async {
    try {
      final user = await authService.signInWithFacebook();
      return Right(user);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
