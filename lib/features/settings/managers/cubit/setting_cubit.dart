import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_easacc/features/settings/data/repo/setting_repo.dart';
import 'package:task_easacc/features/settings/managers/cubit/setting_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final SettingsRepository repo;

  SettingsCubit(this.repo) : super(const SettingsState());

  Future<void> loadInitialData() async {
    emit(state.copyWith(isLoading: true));

    final savedUrl = await repo.loadUrl();
   

    emit(
      state.copyWith(
        url: savedUrl ?? "",
        devices: [],
        isLoading: false,
      ),
    );
  }

  void updateUrl(String value) {
    emit(state.copyWith(url: value));
  }



  Future<void> saveData() async {
    await repo.saveUrl(state.url);
  }

  void selectDevice(String? device) {
    emit(state.copyWith(selectedDevice: device));
  }

   /// SCAN network devices
  Future<void> scanDevices() async {
    emit(state.copyWith(isLoadingDevices: true));

    final allDevices = await repo.scanAllDevices();

    emit(state.copyWith(devices: allDevices, isLoadingDevices: false));
  }
}
