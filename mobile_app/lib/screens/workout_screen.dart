import 'package:flutter/material.dart';
import '../models/workout_model.dart';
import '../services/firestore_service.dart';
import 'add_workout_screen.dart';
import 'edit_workout_screen.dart';

class WorkoutScreen extends StatelessWidget {
  WorkoutScreen({super.key});

  final FirestoreService firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Workouts"),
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

          if (workouts.isEmpty) {
            return const Center(
              child: Text(
                "No workouts yet.\nTap + to add one.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: workouts.length,
            itemBuilder: (context, index) {
              final workout = workouts[index];

              return Card(
                elevation: 4,
                margin: const EdgeInsets.only(bottom: 15),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.green,
                    child: Icon(
                      Icons.fitness_center,
                      color: Colors.white,
                    ),
                  ),

                  title: Text(workout.name),

                  subtitle: Text(
                    "${workout.duration} min • ${workout.calories} kcal",
                  ),

                  trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    IconButton(
      icon: const Icon(
        Icons.edit,
        color: Colors.blue,
      ),
      onPressed: () {
        // Update Screen එකට යන්න
        Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => EditWorkoutScreen(workout: workout),
    ),
  );

      },
    ),
    IconButton(
      icon: const Icon(
        Icons.delete,
        color: Colors.red,
      ),
      onPressed: () async {
        await firestoreService.deleteWorkout(workout.id);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Workout Deleted"),
          ),
        );
      },
    ),
  ],
),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddWorkoutScreen(),
            ),
          );
        },
      ),
    );
  }
}