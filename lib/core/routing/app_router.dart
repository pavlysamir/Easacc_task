import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_easacc/core/di/service_locator.dart';
import 'package:task_easacc/core/routing/routes.dart';
import 'package:task_easacc/features/auth/managers/cubit/auth_cubit.dart';
import 'package:task_easacc/features/auth/presentation/screens/login_screen.dart';
import 'package:task_easacc/features/settings/managers/cubit/setting_cubit.dart';
import 'package:task_easacc/features/settings/presentation/screens/settings_screen.dart';
import 'package:task_easacc/features/settings/presentation/screens/webview_screen.dart';

class AppRouter {
  static String initialRoute =
      // CacheHelper.getBool(key: 'OnBoarding') == true
      //     ? Routes.onBoardingScreen
      //     : Routes.onBoardingScreen;
      Routes.init;

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.init:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<AuthCubit>(),
            child: const LoginScreen(),
          ),
          settings: settings,
        );

      case Routes.settingScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<SettingsCubit>(),
            child: SettingsScreen(),
          ),
          settings: settings,
        );

      case Routes.webScreen:
        return MaterialPageRoute(
          builder: (_) => WebViewScreen(
            url: settings.arguments as String,
          ),
          settings: settings,
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
