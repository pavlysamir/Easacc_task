import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_easacc/core/routing/navigation_services.dart';
import 'package:task_easacc/core/routing/routes.dart';
import 'package:task_easacc/features/settings/managers/cubit/setting_cubit.dart';
import 'package:task_easacc/features/settings/managers/cubit/setting_state.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController urlController;

  @override
  void initState() {
    super.initState();
    urlController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings Page")),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // URL Input
                BlocConsumer<SettingsCubit, SettingsState>(
                  listener: (context, state) {
                    urlController.text = state.url; // تحديث آمن للـ controller
                    urlController.selection = TextSelection.fromPosition(
                      TextPosition(offset: urlController.text.length),
                    );
                  },
                  builder: (context, state) {
                    return TextField(
                      controller: urlController,
                      onChanged: (v) =>
                          context.read<SettingsCubit>().updateUrl(v),
                      decoration: const InputDecoration(
                        labelText: "Enter Web URL",
                        border: OutlineInputBorder(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),

                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: "Select Device",
                    border: OutlineInputBorder(),
                  ),
                  value: state.selectedDevice,
                  items: state.devices
                      .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                      .toList(),
                  onChanged: (value) =>
                      context.read<SettingsCubit>().selectDevice(value),
                ),
                const SizedBox(height: 10),

                state.isLoadingDevices
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: () {
                          context.read<SettingsCubit>().scanDevices();
                        },
                        child: const Text("Scan Devices"),
                      ),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () async {
                    await context.read<SettingsCubit>().saveData();
                    if (context.mounted) {
                      NavigationService().navigateTo(
                        Routes.webScreen,
                        arguments: state.url,
                      );
                    }
                  },
                  child: const Text("Save & Open WebView"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
