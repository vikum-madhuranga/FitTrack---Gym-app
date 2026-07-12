import 'package:flutter/material.dart';
import '../models/workout_model.dart';
import '../services/firestore_service.dart';

class EditWorkoutScreen extends StatefulWidget {
  final Workout workout;

  const EditWorkoutScreen({
    super.key,
    required this.workout,
  });

  @override
  State<EditWorkoutScreen> createState() => _EditWorkoutScreenState();
}

class _EditWorkoutScreenState extends State<EditWorkoutScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController durationController;
  late TextEditingController caloriesController;

  final FirestoreService firestoreService = FirestoreService();

  @override
  void initState() {
    super.initState();

    nameController =
        TextEditingController(text: widget.workout.name);

    durationController =
        TextEditingController(text: widget.workout.duration.toString());

    caloriesController =
        TextEditingController(text: widget.workout.calories.toString());
  }

  Future<void> updateWorkout() async {
    if (_formKey.currentState!.validate()) {
      Workout updatedWorkout = Workout(
        id: widget.workout.id,
        name: nameController.text.trim(),
        duration: int.parse(durationController.text.trim()),
        calories: int.parse(caloriesController.text.trim()),
      );

      await firestoreService.updateWorkout(updatedWorkout);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Workout Updated Successfully"),
          backgroundColor: Colors.blue,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );

      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    durationController.dispose();
    caloriesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Workout"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Workout Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty
                        ? "Enter workout name"
                        : null,
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: durationController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Duration (minutes)",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty
                        ? "Enter duration"
                        : null,
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: caloriesController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Calories Burned",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty
                        ? "Enter calories"
                        : null,
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: updateWorkout,
                  child: const Text(
                    "Update Workout",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}