import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:task_easacc/core/cashe/cache_helper.dart';
import 'package:task_easacc/core/di/service_locator.dart';
import 'package:task_easacc/core/routing/app_router.dart';
import 'package:task_easacc/core/routing/navigation_services.dart';
import 'package:task_easacc/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await CacheHelper.init();

  setUpServiceLocator();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  final NavigationService _navigationService = NavigationService();

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: _navigationService.navigatorKey,
      onGenerateRoute: AppRouter.generateRoute,
      initialRoute: AppRouter.initialRoute,
      title: 'Task Easacc',
    );
  }
}
