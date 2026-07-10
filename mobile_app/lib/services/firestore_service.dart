import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/workout_model.dart';

class FirestoreService {
  final CollectionReference workouts =
      FirebaseFirestore.instance.collection('workouts');

  Future<void> addWorkout(Workout workout) async {
    await workouts.add(workout.toMap());
  }

  Stream<List<Workout>> getWorkouts() {
    return workouts.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Workout.fromMap(
          doc.id,
          doc.data() as Map<String, dynamic>,
        );
      }).toList();
    });
  }

  Future<void> updateWorkout(Workout workout) async {
    await workouts.doc(workout.id).update(workout.toMap());
  }

  Future<void> deleteWorkout(String id) async {
    await workouts.doc(id).delete();
  }
}