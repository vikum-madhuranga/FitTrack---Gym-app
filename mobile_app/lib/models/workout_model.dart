class Workout {
  final String id;
  final String name;
  final int duration;
  final int calories;

  Workout({
    required this.id,
    required this.name,
    required this.duration,
    required this.calories,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'duration': duration,
      'calories': calories,
    };
  }

  factory Workout.fromMap(String id, Map<String, dynamic> map) {
    return Workout(
      id: id,
      name: map['name'] ?? '',
      duration: map['duration'] ?? 0,
      calories: map['calories'] ?? 0,
    );
  }
}