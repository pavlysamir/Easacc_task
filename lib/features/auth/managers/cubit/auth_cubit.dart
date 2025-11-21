import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';
import 'package:task_easacc/features/auth/data/repos/auth_repo.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo repo;

  AuthCubit(this.repo) : super(AuthInitial());

  Future<void> loginWithGoogle() async {
    emit(AuthLoading());
    final result = await repo.signInWithGoogle();

    result.fold(
      (error) => emit(AuthError(error)),
      (user) => emit(AuthSuccess(user)),
    );
  }

  Future<void> loginWithFacebook() async {
    emit(AuthLoading());
    final result = await repo.signInWithFacebook();

    result.fold(
      (error) => emit(AuthError(error)),
      (user) => emit(AuthSuccess(user)),
    );
  }
}
