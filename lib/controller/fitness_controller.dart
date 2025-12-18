import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';

/*class FitnessController extends GetxController {
  var steps = 0.obs;
  var calories = 0.obs;
  var loading = false.obs;

  final Health health = Health();

  Future<void> connectWatch() async {
    loading.value = true;

    try {
      // ❌ Health Connect not supported → skip
      bool supported = await health.isHealthConnectAvailable();
      if (!supported) {
        Get.snackbar(
          "Not Supported",
          "This device does not support Health Connect.\nUsing basic step counter.",
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
        loading.value = false;
        return;
      }

      await _requestPermissions();

      bool allowed = await health.requestAuthorization([
        HealthDataType.STEPS,
        HealthDataType.ACTIVE_ENERGY_BURNED,
      ]);

      if (!allowed) {
        Get.snackbar("Permission Required", "Allow access in Health Connect");
        loading.value = false;
        return;
      }

      await fetchFitnessData();

      Get.snackbar("Connected", "Fitness data synced");
    } catch (e) {
      debugPrint(e.toString());
    }

    loading.value = false;
  }







  /// 🔥 Android runtime permissions
  Future<void> _requestPermissions() async {
    if (!await Permission.activityRecognition.isGranted) {
      await Permission.activityRecognition.request();
    }

    if (!await Permission.sensors.isGranted) {
      await Permission.sensors.request();
    }

    if (await Permission.activityRecognition.isPermanentlyDenied ||
        await Permission.sensors.isPermanentlyDenied) {
      await openAppSettings();
    }
  }


  Future<void> fetchFitnessData() async {
    try {
      final now = DateTime.now();
      final start = DateTime(now.year, now.month, now.day);

      final data = await health.getHealthDataFromTypes(
        startTime: start,
        endTime: now,
        types: [
          HealthDataType.STEPS,
          HealthDataType.ACTIVE_ENERGY_BURNED,
        ],
      );

      int s = 0;
      int c = 0;

      for (var d in data) {
        if (d.value is num) {
          if (d.type == HealthDataType.STEPS) s += (d.value as num).toInt();
          if (d.type == HealthDataType.ACTIVE_ENERGY_BURNED)
            c += (d.value as num).toInt();
        }
      }

      steps.value = s;
      calories.value = c;
    } catch (e) {
      steps.value = 0;
      calories.value = 0;
    }
  }
}*/


// in use this for redmi miui devices  because helth connect is not supported in redmi divices for other devices you can use above code ---
class FitnessController extends GetxController {
  var steps = 0.obs;
  var calories = 0.obs;
  var loading = false.obs;

  StreamSubscription<StepCount>? _stepSub;

  @override
  void onInit() {
    super.onInit();
    connectWatch();
  }

  /// 🔹 User taps Watch icon
  Future<void> connectWatch() async {
    loading.value = true;

    try {
      // 1️⃣ Request runtime permission
      bool granted = await _requestPermission();
      if (!granted) {
        Get.snackbar(
          "Permission Required",
          "Please allow Physical Activity permission",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        loading.value = false;
        return;
      }

      // 2️⃣ Start pedometer
      _startPedometer();

      Get.snackbar(
        "Connected",
        "Step counter activated",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }

    loading.value = false;
  }

  /// 🔥 Runtime permission
  Future<bool> _requestPermission() async {
    var status = await Permission.activityRecognition.status;

    if (status.isGranted) return true;

    status = await Permission.activityRecognition.request();

    if (status.isPermanentlyDenied) {
      await openAppSettings();
      return false;
    }

    return status.isGranted;
  }

  /// 🚶‍♂️ REAL STEP COUNTER (WORKS ON MIUI)
  void _startPedometer() {
    _stepSub?.cancel();

    _stepSub = Pedometer.stepCountStream.listen(
          (StepCount event) {
        steps.value = event.steps;

        // 🔥 Simple calorie formula
        calories.value = (event.steps * 0.04).toInt();
      },
      onError: (error) {
        debugPrint("Pedometer error: $error");
      },
    );
  }

  @override
  void onClose() {
    _stepSub?.cancel();
    super.onClose();
  }
}