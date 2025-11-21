import 'dart:async';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:multicast_dns/multicast_dns.dart';
import 'package:task_easacc/core/cashe/cache_helper.dart';
import 'package:task_easacc/core/cashe/cashe_constance.dart';

class SettingsRepository {
  Future<void> saveUrl(String url) async {
    CacheHelper.set(key: CacheConstants.webUrl, value: url);
  }

  Future<String?> loadUrl() async {
    return CacheHelper.getString(key: CacheConstants.webUrl);
  }

  /// Scan WiFi printers using mDNS
  Future<List<String>> scanWifiPrinters() async {
    final List<String> results = [];

    final MDnsClient client = MDnsClient();
    await client.start();

    await for (final PtrResourceRecord ptr in client.lookup<PtrResourceRecord>(
      ResourceRecordQuery.serverPointer('_printer._tcp.local'),
    )) {
      results.add(ptr.domainName);
    }

    client.stop();
    return results;
  }

  /// Scan Bluetooth devices
  Future<List<String>> scanBluetoothPrinters() async {
    final List<String> devices = [];

    // Listen to scan results
    var subscription = FlutterBluePlus.onScanResults.listen((results) {
      if (results.isNotEmpty) {
        ScanResult r = results.last;

        final name = r.advertisementData.advName;
        if (name.isNotEmpty) {
          devices.add("$name (Bluetooth)");
        }
      }
    }, onError: (e) => print(e));

    // cleanup when scanning stops
    FlutterBluePlus.cancelWhenScanComplete(subscription);

    // Ensure Bluetooth ON
    await FlutterBluePlus.adapterState
        .where((val) => val == BluetoothAdapterState.on)
        .first;

    // Start scan
    await FlutterBluePlus.startScan(timeout: const Duration(seconds: 6));

    // Wait for scanning to end
    await FlutterBluePlus.isScanning.where((val) => val == false).first;

    return devices.toList();
  }

  /// Combine both WiFi + Bluetooth
  Future<List<String>> scanAllDevices() async {
    final wifi = await scanWifiPrinters();
    final bluetooth = await scanBluetoothPrinters();

    return [...wifi.map((e) => "$e (WiFi)"), ...bluetooth];
  }
}
