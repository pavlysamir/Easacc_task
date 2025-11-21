import 'package:equatable/equatable.dart';

class SettingsState extends Equatable {
  final String url;
  final bool isLoading;
  final bool isLoadingDevices;
  final List<String> devices;

  final String? selectedDevice;

  const SettingsState({
    this.url = "",
    this.isLoading = false,
    this.isLoadingDevices = false,
    this.devices = const [],
    this.selectedDevice,
  });

  SettingsState copyWith({
    String? url,
    bool? isLoading,
    bool? isLoadingDevices,
    List<String>? devices,
    String? selectedDevice,
  }) {
    return SettingsState(
      url: url ?? this.url,
      isLoading: isLoading ?? this.isLoading,
      devices: devices ?? this.devices,
      isLoadingDevices: isLoadingDevices ?? this.isLoadingDevices,
      selectedDevice: selectedDevice ?? this.selectedDevice,
    );
  }

  @override
  List<Object?> get props => [
    url,
    isLoading,
    isLoadingDevices,
    devices,
    selectedDevice,
  ];
}
