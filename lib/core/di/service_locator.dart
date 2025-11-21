import 'package:get_it/get_it.dart';
import 'package:task_easacc/features/auth/data/repos/auth_repo.dart';
import 'package:task_easacc/features/auth/data/sources/firebase_auth_services.dart';
import 'package:task_easacc/features/auth/managers/cubit/auth_cubit.dart';
import 'package:task_easacc/features/settings/data/repo/setting_repo.dart';
import 'package:task_easacc/features/settings/managers/cubit/setting_cubit.dart';

final getIt = GetIt.instance;
void setUpServiceLocator() {
  //  Firebase Services
  getIt.registerSingleton<FirebaseAuthService>(FirebaseAuthService());

  //  Auth Repo
  getIt.registerSingleton<AuthRepo>(AuthRepo(getIt<FirebaseAuthService>()));

  // Auth Cubit
  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt<AuthRepo>()));

  //  Settings Repo
  getIt.registerSingleton<SettingsRepository>(SettingsRepository());

  //  Settings Cubit
  getIt.registerFactory<SettingsCubit>(
    () => SettingsCubit(getIt<SettingsRepository>()),
  );
}
