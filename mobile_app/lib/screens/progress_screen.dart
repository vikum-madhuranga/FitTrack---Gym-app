import 'package:flutter/material.dart';

import '../models/workout_model.dart';
import '../services/firestore_service.dart';

class ProgressScreen extends StatelessWidget {
  ProgressScreen({super.key});

  final FirestoreService firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Progress"),
        centerTitle: true,
      ),
      body: StreamBuilder<List<Workout>>(
        stream: firestoreService.getWorkouts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text("Something went wrong"),
            );
          }

          final workouts = snapshot.data ?? [];

          int totalWorkouts = workouts.length;
          int totalDuration = 0;
          int totalCalories = 0;

          for (final workout in workouts) {
            totalDuration += workout.duration;
            totalCalories += workout.calories;
          }

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildCard(
                  title: "Total Workouts",
                  value: totalWorkouts.toString(),
                  icon: Icons.fitness_center,
                  color: Colors.green,
                ),

                const SizedBox(height: 20),

                _buildCard(
                  title: "Total Duration",
                  value: "$totalDuration min",
                  icon: Icons.timer,
                  color: Colors.orange,
                ),

                const SizedBox(height: 20),

                _buildCard(
                  title: "Calories Burned",
                  value: "$totalCalories kcal",
                  icon: Icons.local_fire_department,
                  color: Colors.red,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 5,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}