import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../controller/fitness_controller.dart';
import '../utils/animated_card.dart';

class HomeScreen extends StatelessWidget {
  final FitnessController controller = Get.put(FitnessController());

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Boozin Fitness"),
        actions: [
          IconButton(
              icon: const Icon(Icons.watch),
              tooltip: "Connect Watch",
              onPressed: () {
                controller.connectWatch();
              })
        ],
      ),
      body: Obx(() {
        if (controller.loading.value) {
          return const Center(child: CircularProgressIndicator(color: Colors.orange));
        }
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              AnimatedFitnessCard(
                title: "Steps",
                value: controller.steps.value,
                icon: Icons.directions_walk,
              ),
              const SizedBox(height: 16),
              AnimatedFitnessCard(
                title: "Calories Burned",
                value: controller.calories.value,
                icon: Icons.local_fire_department,
                unit: "KCAL",
              ),
            ],
          ),
        );
      }),
    );
  }
}