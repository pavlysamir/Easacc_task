import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_easacc/core/assets_data/assets_data.dart';
import 'package:task_easacc/core/routing/navigation_services.dart';
import 'package:task_easacc/core/routing/routes.dart';
import 'package:task_easacc/features/auth/managers/cubit/auth_cubit.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            NavigationService().navigateToReplacement(Routes.settingScreen);
          }
        },
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Easacc Login", style: TextStyle(fontSize: 28)),
              const SizedBox(height: 40),

              // Google Button
              ElevatedButton(
                onPressed: () => context.read<AuthCubit>().loginWithGoogle(),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(AssetsData.googleLogo, height: 24),
                    SizedBox(width: 8),
                    Text("Login with Google"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Facebook Button
              ElevatedButton(
                onPressed: () => context.read<AuthCubit>().loginWithFacebook(),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(AssetsData.fLogo, height: 24),

                    SizedBox(width: 8),
                    Text("Login with Facebook"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
